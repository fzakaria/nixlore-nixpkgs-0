From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acl2-minimal: migrate override wrapper to by-name to reduce merge conflicts in all-packages.nix
Date: Fri, 27 Nov 2026 15:20:43 +0000
Message-ID: <594223.patch.398c54df04b1@nixpkgs.nixlore.dev>
In-Reply-To: <594223@nixpkgs.nixlore.dev>
References: <594223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594223/commits/398c54df04b1bbd4d170ec79fc68b90adf3bace5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acl2-minimal/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix          | 2 --
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ac/acl2-minimal/package.nix

diff --git a/pkgs/by-name/ac/acl2-minimal/package.nix b/pkgs/by-name/ac/acl2-minimal/package.nix
new file mode 100644
index 000000000000..77feed10d8df
--- /dev/null
+++ b/pkgs/by-name/ac/acl2-minimal/package.nix
@@ -0,0 +1,7 @@
+{
+  acl2,
+}:
+
+acl2.override {
+  certifyBooks = false;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7aff3bab81ca..41949a23733e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3869,8 +3869,6 @@ with pkgs;
 
   ### DEVELOPMENT / INTERPRETERS
 
-  acl2-minimal = acl2.override { certifyBooks = false; };
-
   uiua-unstable = callPackage ../by-name/ui/uiua/package.nix { uiua_versionType = "unstable"; };
 
   # BQN interpreters and compilers
