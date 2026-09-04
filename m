From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-go: switch to noembed build and bundle libs
Date: Fri, 04 Sep 2026 07:52:05 +0000
Message-ID: <559777.patch.5bf662c854c6@nixpkgs.nixlore.dev>
In-Reply-To: <559777@nixpkgs.nixlore.dev>
References: <559777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559777/commits/5bf662c854c6178cd8131fb83b6021b809291b88
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript-go/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index dedb43a35802..fd03f28cf33b 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -28,6 +28,13 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-q6dMb2ab4uZ3GTrcA7v2JzfmOM+ZzBcJN6gKOpLfM/k=";
 
+  tags = [
+    # Prevent LSP issues. In embed mode, "Go to Definition" fails for built-in types:
+    #   - https://github.com/microsoft/typescript-go/pull/4197
+    #   - https://github.com/microsoft/typescript-go/pull/3840
+    "noembed"
+  ];
+
   ldflags = [
     "-s"
     "-w"
@@ -39,8 +46,16 @@ buildGoModule (finalAttrs: {
     "cmd/tsgo"
   ];
 
+  # When built with the "noembed" tag, the executable must be under "lib/${pname}/" to resolve its paths.
   postInstall = ''
-    ln -s "$out/bin/tsgo" "$out/bin/tsc"
+    lib_dir="$out/lib/${finalAttrs.pname}"
+    mkdir -p "$lib_dir"
+    cp -r internal/bundled/libs/. "$lib_dir"
+
+    mv "$out/bin/tsgo" "$lib_dir/tsc"
+
+    ln -s "$lib_dir/tsc" "$out/bin/tsc"
+    ln -s "$lib_dir/tsc" "$out/bin/tsgo"
   '';
 
   nativeInstallCheckInputs = [
