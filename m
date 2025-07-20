From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] util-linuxMinimal: use fetchurlBoot
Date: Sun, 20 Jul 2025 10:18:57 +0000
Message-ID: <426876.patch.bc20d75ac9ee@nixpkgs.nixlore.dev>
In-Reply-To: <426876@nixpkgs.nixlore.dev>
References: <426876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426876/commits/bc20d75ac9ee87734b8c7a835cca0575cd36ba4f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency chain goes something like:

util-linuxMinimal -> fetchurl -> nss-cacert -> \
python3.13-buildcatrust -> python3 which causes infinite recursion if
a hash is left out. So override fetchurl to fetchurlBoot just for the
minimal util-linux.

(cherry picked from commit c897b562e13be7ac666d2b5fbcbe7dc8a57a7ad9)
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b497bdefdde..1f0a35626962 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11587,6 +11587,7 @@ with pkgs;
   usbrelayd = callPackage ../os-specific/linux/usbrelay/daemon.nix { };
 
   util-linuxMinimal = util-linux.override {
+    fetchurl = stdenv.fetchurlBoot;
     cryptsetupSupport = false;
     nlsSupport = false;
     ncursesSupport = false;
