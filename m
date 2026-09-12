From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nmap: fix Ncat signal propagation
Date: Sat, 12 Sep 2026 17:30:33 +0000
Message-ID: <562650.patch.be40a6865624@nixpkgs.nixlore.dev>
In-Reply-To: <562650@nixpkgs.nixlore.dev>
References: <562650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562650/commits/be40a68656247677e25338e80e286cbe0751f0aa
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmap/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/nm/nmap/package.nix b/pkgs/by-name/nm/nmap/package.nix
index 949325790597..f953ae7ac415 100644
--- a/pkgs/by-name/nm/nmap/package.nix
+++ b/pkgs/by-name/nm/nmap/package.nix
@@ -26,6 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    (fetchpatch2 {
+      name = "fix-ncat-signal-propagation.patch";
+      url = "https://github.com/nmap/nmap/commit/10fc2ebd1b99c90ec668dc34ea3d7c6faf0fa5ff.patch";
+      excludes = [ "CHANGELOG" ];
+      hash = "sha256-1hvlBCpWIws/+LvE7NN9bUPnW0QI7/4o/+YGdWIITOc=";
+    })
     (fetchpatch2 {
       name = "Do-not-call-NSE-if-compiling-without-Lua-support.patch";
       url = "https://github.com/nmap/nmap/commit/4c36cf12f246b52a8d510bdde8becd5c5b3bf8b5.patch";
