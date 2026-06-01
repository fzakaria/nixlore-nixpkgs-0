From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysprof: fix dependency cycle
Date: Mon, 01 Jun 2026 02:00:08 +0000
Message-ID: <526575.patch.e2cc4a8e0a64@nixpkgs.nixlore.dev>
In-Reply-To: <526575@nixpkgs.nixlore.dev>
References: <526575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526575/commits/e2cc4a8e0a640f4a331ee865add6659e8285a5c1
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/profiling/sysprof/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/tools/profiling/sysprof/default.nix b/pkgs/development/tools/profiling/sysprof/default.nix
index 6a7b9633aa0a..275e2c8dc898 100644
--- a/pkgs/development/tools/profiling/sysprof/default.nix
+++ b/pkgs/development/tools/profiling/sysprof/default.nix
@@ -70,6 +70,15 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dinstall-static=false"
   ];
 
+  # need to only wrap the binaries in $out, otherwise $out<->$lib end up with a dependency cycle
+  dontWrapGApps = true;
+
+  postFixup = ''
+    for program in $out/bin/*; do
+      wrapProgram "$program" "''${gappsWrapperArgs[@]}"
+    done
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "sysprof";
