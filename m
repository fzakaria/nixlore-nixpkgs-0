From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/62] isabelleComponents.easychair: init at 3.5
Date: Sun, 27 Sep 2026 12:05:24 +0000
Message-ID: <567461.patch.0144cf9d4880@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/0144cf9d4880f1fa912186f73aa33fdcf9ec2238
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  4 +-
 .../is/isabelleComponents/components.nix      |  1 +
 .../isabelleComponents/easychair/default.nix  | 41 +++++++++++++++++++
 3 files changed, 45 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/easychair/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 712148ba2078..eb83df0688fc 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -111,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/csdp-6.1.1-1' '${isabelleComponents.csdp.settings}' \
       --replace-fail 'contrib/cvc5-1.2.0-1' '${isabelleComponents.cvc5.settings}' \
       --replace-fail 'contrib/e-3.2' '${isabelleComponents.e.settings}' \
+      --replace-fail 'contrib/easychair-3.5' '${isabelleComponents.easychair.settings}' \
       --replace-fail 'contrib/flatlaf-${isabelleComponents.flatlaf.version}' '${isabelleComponents.flatlaf.settings}' \
       --replace-fail 'contrib/isabelle_setup-20250613' '${isabelleComponents.setup.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
@@ -130,7 +131,8 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/jdk-21.0.9 contrib/kodkodi-1.5.7 contrib/nunchaku-0.5 \
            contrib/polyml-5.9.2-2 contrib/scala-3.3.4 contrib/spass-3.8ds-2 \
            contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* \
-           contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1 contrib/bib2xhtml-20190409
+           contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1 contrib/bib2xhtml-20190409 \
+           contrib/easychair-3.5
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 349465062edf..4c0bf30bf26e 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -10,6 +10,7 @@ lib.makeScope newScope (self: {
   csdp = self.callPackage ./csdp { };
   cvc5 = self.callPackage ./cvc5 { };
   e = self.callPackage ./e { };
+  easychair = self.callPackage ./easychair { };
   flatlaf = self.callPackage ./flatlaf { };
   isabelle-linter = self.callPackage ./isabelle-linter { };
   jdk = self.callPackage ./jdk { };
diff --git a/pkgs/by-name/is/isabelleComponents/easychair/default.nix b/pkgs/by-name/is/isabelleComponents/easychair/default.nix
new file mode 100644
index 000000000000..1aee272eb3e5
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/easychair/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  writeTextFile,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "easychair";
+  version = "3.5";
+
+  src = fetchzip {
+    url = "https://easychair.org/publications/easychair.zip";
+    hash = "sha256-lgkuO1i6iS0oLuxn1EahV3MvMS9bKYSgZ9jVcHwdfSA=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/easychair
+    cp ./* $out/share/easychair
+
+    runHook postInstall
+  '';
+
+  passthru.settings = writeTextFile {
+    name = "easychair-settings";
+    text = ''
+      ISABELLE_EASYCHAIR_HOME="${finalAttrs.finalPackage}/share/easychair"
+    '';
+    destination = "/etc/settings";
+  };
+
+  meta = {
+    description = "Easychair LaTeX style for authors";
+    homepage = "https://easychair.org/publications";
+    license = lib.licenses.free;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+    platforms = lib.platforms.all;
+  };
+})
