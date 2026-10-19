From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] nginx: add `dev` output with development headers
Date: Mon, 19 Oct 2026 16:44:41 +0000
Message-ID: <576042.patch.75c1cb7a2c2e@nixpkgs.nixlore.dev>
In-Reply-To: <576042@nixpkgs.nixlore.dev>
References: <576042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576042/commits/75c1cb7a2c2e9a1ba64710d1c0002f683b9684ed
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There doesn't seem to be an officially supported way, so we need to hack
it ourselves.
---
 pkgs/servers/http/nginx/generic.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 8ed18e2d4749..b5fde2c33776 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -92,6 +92,7 @@ mkDerivation {
   outputs = [
     "out"
     "doc"
+    "dev"
   ];
 
   src =
@@ -311,7 +312,17 @@ mkDerivation {
         printf 'load_module %s;\n' "''${sofiles[@]}" > "$out/etc/nginx/dynamic-modules.conf"
       '';
     in
-    postInstall + dynamicPost;
+    postInstall + dynamicPost + ''
+      mkdir -p $dev/include/nginx $dev/nix-support/
+      find src objs -name '*.h' -not -path 'src/os/win32/*' -print0 | xargs -0 -I {} cp -v {} $dev/include/nginx
+
+      cat >$dev/nix-support/setup-hook <<EOF
+      appendToVar preConfigurePhases nginxCFlags
+      nginxCFlags() {
+        appendToVar NIX_CFLAGS_COMPILE "-I$dev/include/nginx"
+      }
+      EOF
+    '';
 
   passthru = {
     inherit modules dynamicModules flavor;
