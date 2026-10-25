From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] mautrix-linkedin: init at 26.09
Date: Sun, 25 Oct 2026 23:27:06 +0000
Message-ID: <579016.patch.d334661d331e@nixpkgs.nixlore.dev>
In-Reply-To: <579016@nixpkgs.nixlore.dev>
References: <579016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579016/commits/d334661d331e53481b1f2c65cf3b390e3fc83e1a
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-linkedin/package.nix | 74 ++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-linkedin/package.nix

diff --git a/pkgs/by-name/ma/mautrix-linkedin/package.nix b/pkgs/by-name/ma/mautrix-linkedin/package.nix
new file mode 100644
index 000000000000..6a4f663c9298
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-linkedin/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  olm,
+  versionCheckHook,
+  # This option enables the use of an experimental pure-Go implementation of
+  # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
+  # is not recommended by the mautrix developers, but they are interested in
+  # people trying it out in non-production-critical environments and reporting
+  # any issues they run into.
+  withGoolm ? false,
+  nix-update-script,
+}:
+
+let
+  cppStdLib = if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++";
+in
+buildGoModule (finalAttrs: {
+  pname = "mautrix-linkedin";
+  version = "26.09";
+  tag = "v0.${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "linkedin";
+    tag = finalAttrs.tag;
+    hash = "sha256-tGgxlcDq5BfGOmabukfDqZ88lcCLx4/WXHOYHuSxO04=";
+  };
+
+  vendorHash = "sha256-6WaikDU5tIMdZdBiAqMPOaiG+mmptTi7GFgPMxB/04E=";
+
+  buildInputs = (lib.optional (!withGoolm) olm) ++ (lib.optional withGoolm stdenv.cc.cc.lib);
+
+  tags = lib.optional withGoolm "goolm";
+  env = lib.optionalAttrs withGoolm {
+    CGO_LDFLAGS = toString [ cppStdLib ];
+  };
+
+  ldflags = [
+    "-X"
+    "main.Tag=${finalAttrs.tag}"
+  ];
+
+  doCheck = true;
+  preCheck = ''
+    # Needed by the tests to be able to find libstdc++
+    export LD_LIBRARY_PATH="${stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
+  ''
+  + (lib.optionalString (!withGoolm) ''
+    # When using libolm, the tests need explicit linking to libstdc++
+    export CGO_LDFLAGS="${cppStdLib}"
+  '');
+
+  postCheck = ''
+    unset LD_LIBRARY_PATH
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/mautrix/linkedin";
+    description = "Matrix-LinkedIn Messaging puppeting bridge";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ logn ];
+    mainProgram = "mautrix-linkedin";
+  };
+})
