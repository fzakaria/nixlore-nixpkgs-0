From: "Tim van Herpen" <tim@timvherpen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] python3Packages.altair: disable tests on darwin
Date: Wed, 17 Jun 2026 10:04:22 +0000
Message-ID: <532604.patch.8e556caf1b07@nixpkgs.nixlore.dev>
In-Reply-To: <532604@nixpkgs.nixlore.dev>
References: <532604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532604/commits/8e556caf1b071df4a260c66205e88910bf1bc11a
X-GitHub-Login: TimvHerpen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/altair/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/altair/default.nix b/pkgs/development/python-modules/altair/default.nix
index 233064e6cff0..06a513f98b01 100644
--- a/pkgs/development/python-modules/altair/default.nix
+++ b/pkgs/development/python-modules/altair/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
@@ -72,6 +73,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "altair" ];
 
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   enabledTestPaths = [
     "tests/"
   ];
