From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpm: remove /nix/store paths in macro file
Date: Sun, 11 Jan 2026 07:22:41 +0000
Message-ID: <478948.patch.2e2e1c7a7cc4@nixpkgs.nixlore.dev>
In-Reply-To: <478948@nixpkgs.nixlore.dev>
References: <478948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478948/commits/2e2e1c7a7cc4643782d0dba71b7424a694a0a645
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/rpm/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
index 73d4ca724464..5eddcd557e08 100644
--- a/pkgs/tools/package-management/rpm/default.nix
+++ b/pkgs/tools/package-management/rpm/default.nix
@@ -19,7 +19,6 @@
   sqlite,
   zstd,
   libcap,
-  darwinMinVersionHook,
   openssl,
   #, libselinux
   rpm-sequoia,
@@ -129,6 +128,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  postInstall = ''
+    # Remove links to /nix/store
+    sed -i -e 's|/nix/store/[^/]\+|/usr|' $out/lib/rpm/macros
+  '';
+
   meta = {
     homepage = "https://www.rpm.org/";
     license = with lib.licenses; [
