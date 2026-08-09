From: "plrigaux" <491172+plrigaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: adding plrigaux
Date: Sun, 09 Aug 2026 18:02:59 +0000
Message-ID: <550862.patch.d5fc5a33cbfc@nixpkgs.nixlore.dev>
In-Reply-To: <550862@nixpkgs.nixlore.dev>
References: <550862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550862/commits/d5fc5a33cbfc76ac94604bacf4f899384bf5f6c7
X-GitHub-Login: plrigaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sysd-manager init at 2.20.10

sysd-manager: init at 2.20.10
---
 maintainers/maintainer-list.nix          | 5 +++++
 pkgs/by-name/sy/sysd-manager/package.nix | 3 ++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3df1f85c9829..23f6701dd1ed 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22580,6 +22580,11 @@
     github = "plebhash";
     githubId = 147345153;
   };
+  plrigaux = {
+    name = "plrigaux";
+    github = "plrigaux";
+    githubId = 491172;
+  };
   pluiedev = {
     email = "hi@pluie.me";
     github = "pluiedev";
diff --git a/pkgs/by-name/sy/sysd-manager/package.nix b/pkgs/by-name/sy/sysd-manager/package.nix
index f7312edbdbfa..0ced1ba514e1 100644
--- a/pkgs/by-name/sy/sysd-manager/package.nix
+++ b/pkgs/by-name/sy/sysd-manager/package.nix
@@ -17,6 +17,8 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sysd-manager";
   version = "2.20.10";
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "plrigaux";
@@ -72,7 +74,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       install -Dm644 data/schemas/io.github.plrigaux.sysd-manager.gschema.xml -t $out/share/gsettings-schemas/$name/glib-2.0/schemas
       glib-compile-schemas $out/share/gsettings-schemas/$name/glib-2.0/schemas/
 
-
       install -Dm644 sysd-manager-proxy/data/io.github.plrigaux.SysDManager.conf "${conf_file}"
       install -Dm644 target/loc/io.github.plrigaux.SysDManager.policy $out/share/polkit-1/actions/io.github.plrigaux.SysDManager.policy
       install -Dm644 sysd-manager-proxy/data/50-io.github.plrigaux.SysDManager.rules $out/share/polkit-1/rules.d/50-io.github.plrigaux.SysDManager.rules
