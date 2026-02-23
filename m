From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chromedriver: build on `big-parallel`
Date: Mon, 23 Feb 2026 21:53:50 +0000
Message-ID: <493458.patch.56d74b91c634@nixpkgs.nixlore.dev>
In-Reply-To: <493458@nixpkgs.nixlore.dev>
References: <493458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493458/commits/56d74b91c6341da70220ec0d6be202cf292f28ee
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building chromedriver from source takes over 4 hours with 2 cores of an
Ampere Q80-30 (like h.n.o uses for aarch64-linux).

https://hydra.nixos.org/build/321812165
---
 pkgs/development/tools/selenium/chromedriver/source.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/selenium/chromedriver/source.nix b/pkgs/development/tools/selenium/chromedriver/source.nix
index 4b07041f4129..dd436754bfe2 100644
--- a/pkgs/development/tools/selenium/chromedriver/source.nix
+++ b/pkgs/development/tools/selenium/chromedriver/source.nix
@@ -18,6 +18,8 @@ chromium.mkDerivation (finalAttrs: {
   # Kill existing postFixup that tries to patchelf things
   postFixup = null;
 
+  requiredSystemFeatures = [ "big-parallel" ];
+
   passthru.tests.version = testers.testVersion { package = chromedriver; };
 
   meta = chromium.meta // {
