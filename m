From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] floorp-bin: migrate to by-name
Date: Sat, 04 Jul 2026 23:45:06 +0000
Message-ID: <538533.patch.e1d61098a903@nixpkgs.nixlore.dev>
In-Reply-To: <538533@nixpkgs.nixlore.dev>
References: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533/commits/e1d61098a903da9a3d7d45ab9cbbadb9c101b9de
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/floorp-bin/package.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix        | 4 ----
 2 files changed, 8 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/fl/floorp-bin/package.nix

diff --git a/pkgs/by-name/fl/floorp-bin/package.nix b/pkgs/by-name/fl/floorp-bin/package.nix
new file mode 100644
index 000000000000..0928354e1a39
--- /dev/null
+++ b/pkgs/by-name/fl/floorp-bin/package.nix
@@ -0,0 +1,8 @@
+{
+  wrapFirefox,
+  floorp-bin-unwrapped,
+}:
+
+wrapFirefox floorp-bin-unwrapped {
+  pname = "floorp-bin";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67b61ac5f698..2295cbd90b57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8676,10 +8676,6 @@ with pkgs;
 
   firefox-esr-140 = firefox-esr;
 
-  floorp-bin = wrapFirefox floorp-bin-unwrapped {
-    pname = "floorp-bin";
-  };
-
   inherit
     ({
       freeoffice = callPackage ../applications/office/softmaker/freeoffice.nix { };
