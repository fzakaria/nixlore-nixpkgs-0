From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocsinventory-agent: add missing `which` runtime dependency
Date: Sat, 01 Aug 2026 20:43:50 +0000
Message-ID: <548198.patch.fb4749c9af3a@nixpkgs.nixlore.dev>
In-Reply-To: <548198@nixpkgs.nixlore.dev>
References: <548198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548198/commits/fb4749c9af3a3791a3294372c159d935927cece2
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocsinventory-agent/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/oc/ocsinventory-agent/package.nix b/pkgs/by-name/oc/ocsinventory-agent/package.nix
index db0ce27c9e37..a6550d81e112 100644
--- a/pkgs/by-name/oc/ocsinventory-agent/package.nix
+++ b/pkgs/by-name/oc/ocsinventory-agent/package.nix
@@ -18,6 +18,7 @@
   usbutils,
   util-linux,
   versionCheckHook,
+  which,
 }:
 
 perlPackages.buildPerlPackage rec {
@@ -75,6 +76,7 @@ perlPackages.buildPerlPackage rec {
         ipmitool # ipmitool
         nmap # nmap
         pciutils # lspci
+        which # which
       ]
       ++ lib.optionals stdenv.hostPlatform.isLinux [
         dmidecode # dmidecode
