From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] mautrix-bluesky: init at 25.10
Date: Sun, 25 Oct 2026 23:27:03 +0000
Message-ID: <579016.patch.cf87889f9ca2@nixpkgs.nixlore.dev>
In-Reply-To: <579016@nixpkgs.nixlore.dev>
References: <579016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579016/commits/cf87889f9ca228916434e1abfcd70a24d0a646a2
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-bluesky/package.nix | 77 +++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-bluesky/package.nix

diff --git a/pkgs/by-name/ma/mautrix-bluesky/package.nix b/pkgs/by-name/ma/mautrix-bluesky/package.nix
new file mode 100644
index 000000000000..f014b02e9236
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-bluesky/package.nix
@@ -0,0 +1,77 @@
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
+  pname = "mautrix-bluesky";
+  version = "25.10";
+  tag = "v0.${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "bluesky";
+    tag = finalAttrs.tag;
+    hash = "sha256-tADkD2WSATOubXiLX76qoqFp5aOst62qx40TjhLN2os=";
+  };
+
+  vendorHash = "sha256-4vX9KV2+TMxKkO7OGTazhDF9jx5/HNbenSUIN8qajLs=";
+
+  buildInputs = (lib.optional (!withGoolm) olm) ++ (lib.optional withGoolm stdenv.cc.cc.lib);
+
+  tags = lib.optional withGoolm "goolm";
+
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
+    homepage = "https://github.com/mautrix/bluesky";
+    description = "Matrix-Bluesky DM puppeting bridge";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      logn
+    ];
+    mainProgram = "mautrix-bluesky";
+  };
+})
