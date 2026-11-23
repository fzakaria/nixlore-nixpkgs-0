From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam: migrate wrapper to by-name
Date: Mon, 23 Nov 2026 21:03:22 +0000
Message-ID: <592260.patch.4171de66feb8@nixpkgs.nixlore.dev>
In-Reply-To: <592260@nixpkgs.nixlore.dev>
References: <592260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592260/commits/4171de66feb8336d01915e0d3bcf57ab5ba64fdd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam/package.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix |  8 --------
 2 files changed, 13 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/pa/pam/package.nix

diff --git a/pkgs/by-name/pa/pam/package.nix b/pkgs/by-name/pa/pam/package.nix
new file mode 100644
index 000000000000..626607b35cc3
--- /dev/null
+++ b/pkgs/by-name/pa/pam/package.nix
@@ -0,0 +1,13 @@
+{
+  stdenv,
+  linux-pam,
+  freebsd,
+  openpam,
+}:
+
+if stdenv.hostPlatform.isLinux then
+  linux-pam
+else if stdenv.hostPlatform.isFreeBSD then
+  freebsd.libpam
+else
+  openpam
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b3d4f153f41..b59bc332495c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7224,14 +7224,6 @@ with pkgs;
 
   open-vm-tools-headless = open-vm-tools.override { withX = false; };
 
-  pam =
-    if stdenv.hostPlatform.isLinux then
-      linux-pam
-    else if stdenv.hostPlatform.isFreeBSD then
-      freebsd.libpam
-    else
-      openpam;
-
   # pam_bioapi ( see http://www.thinkwiki.org/wiki/How_to_enable_the_fingerprint_reader )
 
   procps =
