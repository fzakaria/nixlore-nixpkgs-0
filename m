From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cup-docker-noserver: migrate .override to by-name
Date: Sun, 20 Jul 2025 15:47:01 +0000
Message-ID: <426967.patch.7e7b25fce00c@nixpkgs.nixlore.dev>
In-Reply-To: <426967@nixpkgs.nixlore.dev>
References: <426967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426967/commits/7e7b25fce00c9b9590a22536624174e05de9b82d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cup-docker-noserver/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix                 | 2 --
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/cu/cup-docker-noserver/package.nix

diff --git a/pkgs/by-name/cu/cup-docker-noserver/package.nix b/pkgs/by-name/cu/cup-docker-noserver/package.nix
new file mode 100644
index 000000000000..64597c39dbe4
--- /dev/null
+++ b/pkgs/by-name/cu/cup-docker-noserver/package.nix
@@ -0,0 +1,7 @@
+{
+  cup-docker,
+}:
+
+cup-docker.override {
+  withServer = false;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30e09f146f38..8d1780cf6b54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -323,8 +323,6 @@ with pkgs;
 
   coolercontrol = recurseIntoAttrs (callPackage ../applications/system/coolercontrol { });
 
-  cup-docker-noserver = cup-docker.override { withServer = false; };
-
   dhallDirectoryToNix = callPackage ../build-support/dhall/directory-to-nix.nix { };
 
   dhallPackageToNix = callPackage ../build-support/dhall/package-to-nix.nix { };
