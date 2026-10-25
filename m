From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-linkedin: init at 26.09
Date: Sun, 25 Oct 2026 20:52:55 +0000
Message-ID: <578974.patch.32cb9f768db0@nixpkgs.nixlore.dev>
In-Reply-To: <578974@nixpkgs.nixlore.dev>
References: <578974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578974/commits/32cb9f768db02152048da58e69f6024efedecd50
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-linkedin/package.nix | 71 ++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-linkedin/package.nix

diff --git a/pkgs/by-name/ma/mautrix-linkedin/package.nix b/pkgs/by-name/ma/mautrix-linkedin/package.nix
new file mode 100644
index 000000000000..a5a55ed3f1a0
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-linkedin/package.nix
@@ -0,0 +1,71 @@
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
+  meta = {
+    homepage = "https://github.com/mautrix/linkedin";
+    description = "Matrix-LinkedIn Messaging puppeting bridge";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ logn ];
+    mainProgram = "mautrix-linkedin";
+  };
+})
