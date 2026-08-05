From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] autopen: add Nix signing utilities
Date: Wed, 05 Aug 2026 02:31:53 +0000
Message-ID: <549373.patch.2b871c473968@nixpkgs.nixlore.dev>
In-Reply-To: <549373@nixpkgs.nixlore.dev>
References: <549373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549373/commits/2b871c473968cfc41643b6e74eddbf2498efd9ba
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                     |   3 +
 pkgs/by-name/au/autopen/authenticode.nix      | 170 ++++++++++++
 pkgs/by-name/au/autopen/internal.nix          | 148 +++++++++++
 pkgs/by-name/au/autopen/package.nix           |  25 ++
 pkgs/by-name/au/autopen/sign.nix              |  76 ++++++
 pkgs/by-name/au/autopen/signing-key.nix       | 242 ++++++++++++++++++
 pkgs/by-name/au/autopen/tests/default.nix     |  45 ++++
 .../test-rsa3072-pkcs1-sha256-signing-key.bin | Bin 0 -> 1848 bytes
 pkgs/by-name/au/autopen/x509.nix              | 138 ++++++++++
 9 files changed, 847 insertions(+)
 create mode 100644 pkgs/by-name/au/autopen/authenticode.nix
 create mode 100644 pkgs/by-name/au/autopen/internal.nix
 create mode 100644 pkgs/by-name/au/autopen/sign.nix
 create mode 100644 pkgs/by-name/au/autopen/signing-key.nix
 create mode 100644 pkgs/by-name/au/autopen/tests/default.nix
 create mode 100644 pkgs/by-name/au/autopen/tests/test-rsa3072-pkcs1-sha256-signing-key.bin
 create mode 100644 pkgs/by-name/au/autopen/x509.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index 80804f901772..573f7604ea0f 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -528,3 +528,6 @@ pkgs/by-name/wa/warp-terminal/  @emilytrau @imadnyc @4evy @johnrtitor
 /nixos/lib/testing                                          @NixOS/test-driver
 /nixos/tests/nixos-test-driver                              @NixOS/test-driver
 /nixos/modules/virtualisation/nspawn-container/run-nspawn   @NixOS/test-driver
+
+# Boot security
+/pkgs/by-name/au/autopen    @NixOS/boot-security
diff --git a/pkgs/by-name/au/autopen/authenticode.nix b/pkgs/by-name/au/autopen/authenticode.nix
new file mode 100644
index 000000000000..e5ed5952d427
--- /dev/null
+++ b/pkgs/by-name/au/autopen/authenticode.nix
@@ -0,0 +1,170 @@
+{
+  lib,
+  buildPackages,
+  autopen,
+}:
+
+let
+  inherit (lib)
+    concatMapStringsSep
+    escapeURL
+    extendMkDerivation
+    getLib
+    splitString
+    unsafeGetAttrPos
+    ;
+
+  inherit (autopen)
+    sign
+    ;
+
+  inherit (autopen.internal)
+    mkCliDerivationBuilder
+    ;
+
+  inherit (autopen.authenticode)
+    attachSignature
+    mkSignedAttrsForPe
+    ;
+
+  mkSystemdSbsignDerivation = mkCliDerivationBuilder {
+    package = getLib buildPackages.systemd;
+    exe = "${getLib buildPackages.systemd}/lib/systemd/systemd-sbsign";
+    attrPrefix = "systemdSbsign";
+  };
+
+  escapeURLPath = path: concatMapStringsSep "/" escapeURL (splitString "/" path);
+in
+{
+  mkSignedAttrsForPe = extendMkDerivation {
+    constructDrv = mkSystemdSbsignDerivation;
+
+    extendDrvArgs =
+      finalAttrs:
+      {
+        pname,
+        version,
+        certificate,
+        peFile,
+        pos ? unsafeGetAttrPos "pname" args,
+        ...
+      }@args:
+      {
+        name = "${pname}-${version}-${baseNameOf peFile}.signed-attrs.der";
+
+        systemdSbsignArgs = [
+          "sign"
+          finalAttrs.certificateArgs
+          {
+            prepareOfflineSigning = true;
+            output = placeholder "out";
+          }
+          peFile
+        ];
+
+        # `systemd-sbsign(1)` expects a PEM‐encoded certificate, but
+        # autopen produces DER-encoded certificates. We explicitly
+        # use the default OpenSSL provider, which takes `file://`
+        # URLs and accepts both encodings.
+        certificateArgs = {
+          certificateSource = "provider:default";
+          certificate = "file://${escapeURLPath "${certificate}"}";
+        };
+
+        certificateNotBefore = certificate.certificateParams.notBefore;
+
+        preSystemdSbsign = ''
+          export SOURCE_DATE_EPOCH="$(date --date="$certificateNotBefore" +%s)"
+        '';
+
+        inherit pos;
+      };
+  };
+
+  attachSignature = extendMkDerivation {
+    constructDrv = mkSystemdSbsignDerivation;
+
+    extendDrvArgs =
+      finalAttrs:
+      {
+        pname,
+        version,
+        signature,
+        passthru ? { },
+        pos ? unsafeGetAttrPos "pname" args,
+        ...
+      }@args:
+      let
+        signedAttrs = signature.message;
+      in
+      {
+        name = "${pname}-${version}-${baseNameOf signedAttrs.peFile}.signed";
+
+        systemdSbsignArgs = [
+          "sign"
+          signedAttrs.certificateArgs
+          {
+            signedData = signedAttrs;
+            signedDataSignature = signature;
+            output = placeholder "out";
+          }
+          signedAttrs.peFile
+        ];
+
+        passthru = {
+          inherit (signedAttrs) certificate peFile;
+          inherit signedAttrs;
+        }
+        // passthru;
+
+        inherit pos;
+      };
+  };
+
+  mkSignedPe = extendMkDerivation {
+    constructDrv = attachSignature;
+
+    # Ensure that the signing key doesn’t leak from the derivation.
+    excludeDrvArgNames = [ "signingKey" ];
+
+    extendDrvArgs =
+      finalAttrs:
+      {
+        pname,
+        version,
+        signingKey,
+        certificate,
+        peFile,
+        pos ? unsafeGetAttrPos "pname" args,
+        meta ? { },
+        ...
+      }@args:
+      {
+        signature = sign {
+          inherit signingKey;
+
+          message = mkSignedAttrsForPe {
+            inherit
+              pname
+              version
+              certificate
+              peFile
+              pos
+              ;
+
+            meta = meta // {
+              ${if meta ? description then "description" else null} = "${meta.description} (to be signed)";
+            };
+          };
+
+          inherit pos;
+
+          meta = meta // {
+            ${if meta ? description then "description" else null} = "${meta.description} (signature)";
+          };
+        };
+
+        inherit pos;
+      };
+  };
+}
diff --git a/pkgs/by-name/au/autopen/internal.nix b/pkgs/by-name/au/autopen/internal.nix
new file mode 100644
index 000000000000..942e4e871964
--- /dev/null
+++ b/pkgs/by-name/au/autopen/internal.nix
@@ -0,0 +1,148 @@
+{
+  lib,
+  stdenvNoCC,
+  autopen,
+}:
+
+let
+  inherit (lib)
+    concatMap
+    concatMapStringsSep
+    extendMkDerivation
+    isAttrs
+    isDerivation
+    match
+    splitStringBy
+    substring
+    toLower
+    toUpper
+    ;
+
+  inherit (lib.generators)
+    mkValueStringDefault
+    ;
+
+  inherit (lib.cli)
+    toCommandLine
+    ;
+
+  inherit (autopen.internal)
+    mkCliDerivationBuilder
+    ;
+
+  splitCamelCase = splitStringBy (_prev: curr: match "[A-Z]" curr != null) true;
+
+  toKebabCase = camelCase: concatMapStringsSep "-" toLower (splitCamelCase camelCase);
+
+  optionFormat = optionName: {
+    option = "--${toKebabCase optionName}";
+    sep = "=";
+    explicitBool = false;
+  };
+in
+{
+  mkCliDerivationBuilder =
+    {
+      package,
+      exe,
+      attrPrefix,
+    }:
+    extendMkDerivation {
+      constructDrv = stdenvNoCC.mkDerivation;
+
+      extendDrvArgs =
+        finalAttrs:
+        {
+          nativeBuildInputs ? [ ],
+          ...
+        }@args:
+        {
+          nativeBuildInputs = [ package ] ++ nativeBuildInputs;
+
+          buildCommand = ''
+            runHook "pre$hookName"
+
+            echoCmd "$exeName flags" "''${exeFlags[@]}"
+            "$exe" "''${exeFlags[@]}"
+
+            runHook "post$hookName"
+          '';
+
+          inherit exe;
+
+          exeName = baseNameOf exe;
+
+          exeFlags = concatMap (
+            component:
+            if isAttrs component && !isDerivation component then
+              toCommandLine optionFormat component
+            else
+              [ (mkValueStringDefault { } component) ]
+          ) args."${attrPrefix}Args";
+
+          hookName = toUpper (substring 0 1 attrPrefix) + substring 1 (-1) attrPrefix;
+
+          strictDeps = true;
+
+          __structuredAttrs = true;
+        };
+    };
+
+  mkAutopenDerivation = mkCliDerivationBuilder {
+    package = autopen;
+    exe = "autopen";
+    attrPrefix = "autopen";
+  };
+
+  /**
+    Hide a derivation’s internals.
+
+    This is used to abstract away implementation details so that
+    secret capabilities used at build time don’t trivially leak out of
+    a derivation to consumers of its outputs.
+
+    Note that pulling `drv.drvPath` pulls in the transitive build
+    dependency closure of `drv`, including built outputs, so this is
+    not foolproof. Hiding `drvPath` wouldn’t solve this, as any
+    derivation that uses the output of `drv` would itself have a
+    `drvPath` that behaves the same way. Therefore, this should
+    unfortunately be considered a best‐effort approach under current
+    Nix semantics.
+
+    # Inputs
+
+    `drv`
+    : The derivation to hide the internals of.
+
+    # Type
+
+    ```
+    hideDerivation :: Derivation -> Derivation
+    ```
+  */
+  hideDerivation =
+    drv:
+    assert isDerivation drv && drv.outputs == [ "out" ];
+    let
+      hiddenDrv = {
+        inherit (drv)
+          type
+          name
+          system
+          outPath
+          drvPath
+          outputs
+          outputName
+          strictDeps
+          __structuredAttrs
+          passthru
+          meta
+          ;
+
+        out = hiddenDrv;
+        all = [ hiddenDrv ];
+      }
+      // drv.passthru;
+    in
+    hiddenDrv;
+}
diff --git a/pkgs/by-name/au/autopen/package.nix b/pkgs/by-name/au/autopen/package.nix
index f64041893e8e..09b03b96f3e9 100644
--- a/pkgs/by-name/au/autopen/package.nix
+++ b/pkgs/by-name/au/autopen/package.nix
@@ -32,6 +32,31 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
+  passthru = {
+    internal = callPackage ./internal.nix { };
+
+    signingKey = callPackage ./signing-key.nix { };
+
+    sign = callPackage ./sign.nix { };
+
+    x509 = callPackage ./x509.nix { };
+
+    authenticode = callPackage ./authenticode.nix { };
+
+    mkTest = callPackage ./tests { };
+
+    testSigningKey = autopen.signingKey.import {
+      name = "autopen-test-rsa3072-pkcs1-sha256";
+      path = ./tests/test-rsa3072-pkcs1-sha256-signing-key.bin;
+    };
+
+    tests = {
+      softwareKey = autopen.mkTest {
+        signingKey = autopen.testSigningKey;
+      };
+    };
+  };
+
   meta = {
     description = "Cryptographic signing tool with an object‐capability interface";
     homepage = "https://github.com/emilazy/autopen";
diff --git a/pkgs/by-name/au/autopen/sign.nix b/pkgs/by-name/au/autopen/sign.nix
new file mode 100644
index 000000000000..29b340ad5ee4
--- /dev/null
+++ b/pkgs/by-name/au/autopen/sign.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  autopen,
+}:
+
+let
+  inherit (lib)
+    unsafeGetAttrPos
+    ;
+
+  inherit (autopen.internal)
+    hideDerivation
+    mkAutopenDerivation
+    ;
+in
+
+/**
+  Sign a message with a signing key.
+
+  # Inputs
+
+  `signingKey`
+  : The signing key to use.
+
+  `message`
+  : The path to the message to sign.
+
+  `pos` (optional)
+  : The position for the signature derivation.
+
+  `meta` (optional)
+  : The metadata for the signature derivation.
+
+  # Type
+
+  ```
+  sign ::
+    {
+      signingKey :: SigningKey,
+      message :: StorePath,
+      pos :: { file :: String, line :: Int } | Null,
+      meta :: AttrSet,
+    } -> Derivation
+  ```
+*/
+{
+  signingKey,
+  message,
+  pos ? unsafeGetAttrPos "message" args,
+  meta ? { },
+}@args:
+hideDerivation (mkAutopenDerivation {
+  name = "${message.name}.sig";
+
+  inherit signingKey message;
+
+  autopenArgs = [
+    "sign"
+    {
+      inherit signingKey;
+      output = placeholder "out";
+    }
+    message
+  ];
+
+  # Keys shouldn’t propagate to outputs.
+  allowedRequisites = [ "out" ];
+
+  passthru = {
+    # TODO: This is technically a little strange in terms of the
+    # cryptographic semantics, but it’s convenient.
+    inherit message;
+  };
+
+  inherit pos meta;
+})
diff --git a/pkgs/by-name/au/autopen/signing-key.nix b/pkgs/by-name/au/autopen/signing-key.nix
new file mode 100644
index 000000000000..cf729f25cc5b
--- /dev/null
+++ b/pkgs/by-name/au/autopen/signing-key.nix
@@ -0,0 +1,242 @@
+{
+  lib,
+  autopen,
+}:
+
+let
+  inherit (lib)
+    hashString
+    unsafeGetAttrPos
+    ;
+
+  inherit (autopen.internal)
+    hideDerivation
+    mkAutopenDerivation
+    ;
+
+  /**
+    Produce a fake derivation object with a given `outPath`.
+
+    This differs from `lib.toDerivation` in that it does not depend on
+    `storePaths`.
+
+    # Inputs
+
+    `outPath`
+    : The output path for the derivation.
+
+    `attrs`
+    : Any additional attributes to include in the derivation.
+
+    # Type
+
+    ```
+    fakeDerivation :: String -> AttrSet -> Derivation
+    ```
+  */
+  fakeDerivation =
+    outPath: attrs:
+    let
+      drv = {
+        type = "derivation";
+
+        outputs = [ "out" ];
+        out = drv;
+        all = [ drv ];
+        outputName = "out";
+
+        inherit outPath;
+      }
+      // attrs;
+    in
+    drv;
+in
+{
+  /**
+    Import a signing key from an existing path.
+
+    ::: {.warning}
+    The contents of the path will be copied into the store; **this is
+    insecure to use with software keys**.
+
+    Outside of testing, you should use remote keys that do not
+    contain private key material, likely through
+    `autopen.signingKey.remote`.
+    :::
+
+    # Inputs
+
+    `name`
+    : The name to use for the signing key derivation.
+
+    `path`
+    : The path containing the signing key.
+
+    `pos` (optional)
+    : The position for the signing key derivation.
+
+    `meta` (optional)
+    : The metadata for the signing key derivation.
+
+    # Type
+
+    ```
+    import ::
+      {
+        name :: String,
+        path :: Path | Derivation,
+        pos :: { file :: String, line :: Int } | Null,
+        meta :: AttrSet,
+      } -> SigningKey
+    ```
+  */
+  import =
+    {
+      name,
+      path,
+      pos ? unsafeGetAttrPos "name" args,
+      meta ? { },
+    }@args:
+    let
+      signingKey = fakeDerivation "${path}" {
+        inherit name verificationKey;
+        meta = meta // {
+          ${if pos != null then "position" else null} = "${pos.file}:${toString pos.line}";
+        };
+      };
+
+      verificationKey = hideDerivation (mkAutopenDerivation {
+        name = "${name}-verification-key";
+
+        autopenArgs = [
+          "signing-key"
+          "get-verification-key"
+          {
+            inherit signingKey;
+            output = placeholder "out";
+          }
+        ];
+
+        inherit pos;
+
+        meta = meta // {
+          ${if meta ? description then "description" else null} = "${meta.description} (verification key)";
+        };
+      });
+    in
+    signingKey;
+
+  /**
+    Create a remote signing key.
+
+    These are stubs that reference signing keys accessible through
+    a remote server (see `autopen signing-key remote` and
+    `autopen serve`).
+
+    # Inputs
+
+    `name`
+    : The name to use for the signing key derivation.
+
+    `socketPath` (optional, default: `"/run/autopen/socket"`)
+    : The path to the autopen server’s Unix socket inside the Nix
+      build environment.
+
+    `verificationKey`
+    : The path to the verification key file corresponding to the
+      signing key.
+
+    `pos` (optional)
+    : The position for the signing key derivation.
+
+    `meta` (optional)
+    : The metadata for the signing key derivation.
+
+    # Type
+
+    ```
+    remote ::
+      {
+        name :: String,
+        socketPath :: String,
+        verificationKey :: VerificationKey,
+        pos :: { file :: String, line :: Int } | Null,
+        meta :: AttrSet,
+      } -> SigningKey
+    ```
+  */
+  remote =
+    {
+      name,
+      socketPath ? "/run/autopen/socket",
+      verificationKey,
+      pos ? unsafeGetAttrPos "name" args,
+      meta ? { },
+    }@args:
+    let
+      verificationKey = fakeDerivation "${args.verificationKey}" {
+        name = "${name}-verification-key";
+
+        meta = meta // {
+          ${if meta ? description then "description" else null} = "${meta.description} (verification key)";
+          ${if pos != null then "position" else null} = "${pos.file}:${toString pos.line}";
+        };
+      };
+
+      # We need a store path to use as a file reference for the
+      # remote key.
+      #
+      # Ideally, this would be an unforgeable capability
+      # passed down from the builder’s autopen configuration. The
+      # best we can do with Nix as it exists is to create a store
+      # path that is stable and unique for a given remote key
+      # configuration.
+      #
+      # The fundamental property this ensures is that derivations
+      # that don’t include this store path in their build‐time
+      # closure cannot use the corresponding key. This preserves the
+      # fundamental guarantees of the Nix model, and lets us expose
+      # signing capabilities inside the build sandbox without letting
+      # arbitrary packages with compromised upstreams sign anything.
+      #
+      # We can’t stop derivations that shouldn’t have
+      # access to this from reconstructing it independently for a
+      # given key configuration, but this and the `drvPath` hole can
+      # be detected by CI. In any case, this is more a matter of
+      # defence‐in‐depth; the capability model of autopen is not
+      # intended as a strong protection against a compromise of
+      # Nixpkgs itself.
+      #
+      # We use an empty directory here, as files can could be subject
+      # to a hard‐linking attack via store optimization.
+      fileRefPath = builtins.path {
+        path = ./.;
+        name = "${name}-key-handle-${hashString "sha256" "${verificationKey}"}";
+        filter = _: _: false;
+      };
+    in
+    mkAutopenDerivation {
+      name = "${name}-signing-key";
+
+      autopenArgs = [
+        "signing-key"
+        "remote"
+        "create"
+        {
+          inherit socketPath fileRefPath verificationKey;
+          output = placeholder "out";
+        }
+      ];
+
+      allowedRequisites = [
+        "out"
+        fileRefPath
+      ];
+
+      passthru = {
+        inherit socketPath fileRefPath verificationKey;
+      };
+
+      inherit pos meta;
+    };
+}
diff --git a/pkgs/by-name/au/autopen/tests/default.nix b/pkgs/by-name/au/autopen/tests/default.nix
new file mode 100644
index 000000000000..ede1af6a8085
--- /dev/null
+++ b/pkgs/by-name/au/autopen/tests/default.nix
@@ -0,0 +1,45 @@
+{
+  writeText,
+  autopen,
+  linkFarm,
+  runCommand,
+}:
+
+{
+  signingKey,
+}:
+
+let
+  message = writeText "autopen-test-message" ''
+    squeamish ossifrage
+  '';
+
+  signature = autopen.sign {
+    inherit signingKey message;
+  };
+in
+linkFarm "autopen-test" {
+  inherit signingKey;
+  inherit (signingKey) verificationKey;
+
+  inherit message signature;
+
+  signature-check =
+    runCommand "autopen-test-signature-check"
+      {
+        nativeBuildInputs = [
+          autopen
+        ];
+        inherit (signingKey) verificationKey;
+        inherit signature message;
+        strictDeps = true;
+        __structuredAttrs = true;
+      }
+      ''
+        autopen verify \
+          --verification-key="$verificationKey" \
+          --signature="$signature" \
+          -- "$message"
+        touch -- "$out"
+      '';
+}
diff --git a/pkgs/by-name/au/autopen/tests/test-rsa3072-pkcs1-sha256-signing-key.bin b/pkgs/by-name/au/autopen/tests/test-rsa3072-pkcs1-sha256-signing-key.bin
new file mode 100644
index 0000000000000000000000000000000000000000..9d37a175495673c5536d38fb4bc994df0a84d3de
GIT binary patch
literal 1848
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
YkxLr=rcd0bI;-V`Z_=ODqR<Ku0NPY(tpET3

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/au/autopen/x509.nix b/pkgs/by-name/au/autopen/x509.nix
new file mode 100644
index 000000000000..2637ad8d7a81
--- /dev/null
+++ b/pkgs/by-name/au/autopen/x509.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  autopen,
+}:
+
+let
+  inherit (lib)
+    extendMkDerivation
+    unsafeGetAttrPos
+    ;
+
+  inherit (autopen)
+    sign
+    ;
+
+  inherit (autopen.internal)
+    mkAutopenDerivation
+    ;
+
+  inherit (autopen.x509)
+    attachSignature
+    mkTbsCertificateForSelfSigning
+    ;
+in
+{
+  mkTbsCertificateForSelfSigning = extendMkDerivation {
+    constructDrv = mkAutopenDerivation;
+
+    extendDrvArgs =
+      finalAttrs:
+      {
+        name,
+        passthru ? { },
+        pos ? unsafeGetAttrPos "name" args,
+        ...
+      }@args:
+      {
+        name = "${name}.tbs-certificate.der";
+
+        autopenArgs = [
+          "x509"
+          "create-tbs-certificate"
+          finalAttrs.certificateParams
+          { output = placeholder "out"; }
+        ];
+
+        passthru = {
+          inherit (finalAttrs.certificateParams) verificationKey;
+        }
+        // passthru;
+
+        inherit pos;
+      };
+  };
+
+  attachSignature = extendMkDerivation {
+    constructDrv = mkAutopenDerivation;
+
+    extendDrvArgs =
+      finalAttrs:
+      {
+        name,
+        signature,
+        passthru ? { },
+        pos ? unsafeGetAttrPos "name" args,
+        ...
+      }@args:
+      let
+        tbsCertificate = signature.message;
+      in
+      {
+        name = "${name}.cer";
+
+        autopenArgs = [
+          "x509"
+          "create-certificate"
+          tbsCertificate.certificateParams
+          {
+            inherit signature;
+            output = placeholder "out";
+          }
+        ];
+
+        passthru = {
+          inherit (tbsCertificate) verificationKey certificateParams;
+          inherit tbsCertificate signature;
+        }
+        // passthru;
+
+        inherit pos;
+      };
+  };
+
+  mkSelfSignedCertificate = extendMkDerivation {
+    constructDrv = attachSignature;
+
+    # Ensure that the signing key doesn’t leak from the derivation.
+    excludeDrvArgNames = [ "signingKey" ];
+
+    extendDrvArgs =
+      finalAttrs:
+      {
+        name,
+        signingKey,
+        certificateParams,
+        pos ? unsafeGetAttrPos "name" args,
+        meta ? { },
+        ...
+      }@args:
+      {
+        signature = sign {
+          inherit signingKey;
+
+          message = mkTbsCertificateForSelfSigning {
+            inherit name;
+
+            certificateParams = certificateParams // {
+              inherit (signingKey) verificationKey;
+            };
+
+            inherit pos;
+
+            meta = meta // {
+              ${if meta ? description then "description" else null} = "${meta.description} (to be signed)";
+            };
+          };
+
+          inherit pos;
+
+          meta = meta // {
+            ${if meta ? description then "description" else null} = "${meta.description} (signature)";
+          };
+        };
+
+        inherit pos meta;
+      };
+  };
+}
