From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headscale: 0.29.7 -> 0.29.8
Date: Thu, 26 Nov 2026 22:25:58 +0000
Message-ID: <593885.patch.33536a7d10f4@nixpkgs.nixlore.dev>
In-Reply-To: <593885@nixpkgs.nixlore.dev>
References: <593885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593885/commits/33536a7d10f470c05faae7a4df1fadad01940316
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/juanfont/headscale/compare/v0.29.7...v0.29.8

Changelog: https://github.com/juanfont/headscale/releases/tag/v0.29.8
(cherry picked from commit ff6bc52186fe3155f94fc754d96da4b9ec27adb0)
---
 pkgs/by-name/he/headscale/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/headscale/package.nix b/pkgs/by-name/he/headscale/package.nix
index 7e901eb535a9..4d40d4d22f35 100644
--- a/pkgs/by-name/he/headscale/package.nix
+++ b/pkgs/by-name/he/headscale/package.nix
@@ -5,19 +5,20 @@
   installShellFiles,
   iana-etc,
   libredirect,
+  nix-update-script,
   nixosTests,
   postgresql,
   stdenv,
 }:
 buildGo127Module (finalAttrs: {
   pname = "headscale";
-  version = "0.29.7";
+  version = "0.29.8";
 
   src = fetchFromGitHub {
     owner = "juanfont";
     repo = "headscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PmbCdLDqBfz8iqnGRU3XWQU7gvrQ/jeAdYc3mvvjWGk=";
+    hash = "sha256-hb57o443dOI0PL0BiatIO0LjvjH5dOgjPXGNLCg8p0c=";
   };
 
   postPatch = ''
@@ -50,10 +51,15 @@ buildGo127Module (finalAttrs: {
       --zsh <($out/bin/headscale completion zsh)
   '';
 
-  passthru.tests = { inherit (nixosTests) headscale; };
+  passthru = {
+    tests = { inherit (nixosTests) headscale; };
+
+    updateScript = nix-update-script { extraArgs = [ "--version-regex=^v([0-9.]+)$" ]; };
+  };
 
   meta = {
     homepage = "https://github.com/juanfont/headscale";
+    changelog = "https://github.com/juanfont/headscale/releases/tag/v${finalAttrs.version}";
     description = "Open source, self-hosted implementation of the Tailscale control server";
     longDescription = ''
       Tailscale is a modern VPN built on top of Wireguard. It works like an
