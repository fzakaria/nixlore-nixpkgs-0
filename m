From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] gomodel: 0.1.105 -> 0.1.107
Date: Sat, 10 Oct 2026 10:47:10 +0000
Message-ID: <572448.patch.0d6e974acfdf@nixpkgs.nixlore.dev>
In-Reply-To: <572448@nixpkgs.nixlore.dev>
References: <572448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572448/commits/0d6e974acfdfac58a149247ae157f6d89985e031
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomodel/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/gomodel/package.nix b/pkgs/by-name/go/gomodel/package.nix
index 393feff5a86b..de2ffc89f934 100644
--- a/pkgs/by-name/go/gomodel/package.nix
+++ b/pkgs/by-name/go/gomodel/package.nix
@@ -10,7 +10,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gomodel";
-  version = "0.1.105";
+  version = "0.1.107";
 
   __structuredAttrs = true;
 
@@ -18,13 +18,13 @@ buildGo127Module (finalAttrs: {
     owner = "ENTERPILOT";
     repo = "GoModel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7mdpK2voohBtzQetzWLz632gwl2MS+BJv89ZyM1PmGQ=";
+    hash = "sha256-l1LX6YZWOsIDHiqqcVY6gJ+iRaXHxPUO4movK+L2ad4=";
   };
 
-  vendorHash = "sha256-WUb7dWr3sS/4Gpfm5lSkzhZ+EXe3aEeO+wExXojURGg=";
+  vendorHash = "sha256-miLdqw7XJEgX23cZPwL6C09cYXZfVM5uzJhYIJRKC/Y=";
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/web/dashboard";
-    hash = "sha256-sASMrE9jlS68Kymc5rhWsYysSiL2Na5pX1joloKXIUo=";
+    hash = "sha256-w/Q0PQeX3HmbRRZi3uT5slPVmY/H5Y1nVOeYtgCpRVE=";
   };
 
   # paraglide-js plugins are resolved via `./node_modules/...` paths in
@@ -46,11 +46,11 @@ buildGo127Module (finalAttrs: {
   # Tests require network services (Redis, Postgres, etc.)
   doCheck = false;
 
-  # nixpkgs has Go 1.27.1; go.mod requires 1.27.2 (a patch release with no
+  # nixpkgs has Go 1.27.2; go.mod requires 1.27.3 (a patch release with no
   # new language features). Lower the directive to match the available
   # toolchain. `go mod tidy` later will restore the real value.
   prePatch = ''
-    sed -i 's/^go 1\.27\.2$/go 1.27.1/' go.mod
+    sed -i 's/^go 1\.27\.3$/go 1.27.2/' go.mod
   '';
 
   preBuild = ''
