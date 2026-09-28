From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librenms: 26.8.1 -> 26.9.1.1
Date: Mon, 28 Sep 2026 13:08:59 +0000
Message-ID: <567869.patch.99b982385250@nixpkgs.nixlore.dev>
In-Reply-To: <567869@nixpkgs.nixlore.dev>
References: <567869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567869/commits/99b982385250f173f741b813936698bceac4337a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/librenms/librenms/compare/26.8.1...26.9.1.1
---
 pkgs/by-name/li/librenms/broken-binary-paths.diff | 2 +-
 pkgs/by-name/li/librenms/package.nix              | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/librenms/broken-binary-paths.diff b/pkgs/by-name/li/librenms/broken-binary-paths.diff
index 6d98165bf7e6..62c312a34678 100644
--- a/pkgs/by-name/li/librenms/broken-binary-paths.diff
+++ b/pkgs/by-name/li/librenms/broken-binary-paths.diff
@@ -9,7 +9,7 @@ index 2d73cce81..b0110540b 100644
 -        // make sure we have full path to binaries in case PATH isn't set
 -        foreach (['fping', 'fping6', 'snmpgetnext', 'rrdtool', 'traceroute'] as $bin) {
 -            if (! is_executable($this->get($bin))) {
--                $this->persist($bin, $this->locateBinary($bin));
+-                $this->persistDefault($bin, $this->locateBinary($bin));
 -            }
 -        }
 -
diff --git a/pkgs/by-name/li/librenms/package.nix b/pkgs/by-name/li/librenms/package.nix
index 529e3d851cdf..759b9230593f 100644
--- a/pkgs/by-name/li/librenms/package.nix
+++ b/pkgs/by-name/li/librenms/package.nix
@@ -24,16 +24,16 @@ let
 in
 phpPackage.buildComposerProject2 rec {
   pname = "librenms";
-  version = "26.8.1";
+  version = "26.9.1.1";
 
   src = fetchFromGitHub {
     owner = "librenms";
     repo = "librenms";
     tag = version;
-    hash = "sha256-Cp05yXHiYj2RRxaRWxydxVuOnXJ5ren25XSt59rudkY=";
+    hash = "sha256-If82E9XkjtC4v5hixf8JMxV3mp7wdgKF8B13IrxgZrE=";
   };
 
-  vendorHash = "sha256-GNdPN8JfaBjtq9vAekuXmLCj7qn5xMMignlSfkXcElo=";
+  vendorHash = "sha256-9qCNFPUZOAm7qVOd6ajDNOCIs02n6L6VMrT9DDnnVKc=";
 
   php = phpPackage;
 
