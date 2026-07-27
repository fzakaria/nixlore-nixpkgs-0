From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cachier: fix build
Date: Mon, 27 Jul 2026 11:51:40 +0000
Message-ID: <546270.patch.254e86ead9f5@nixpkgs.nixlore.dev>
In-Reply-To: <546270@nixpkgs.nixlore.dev>
References: <546270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546270/commits/254e86ead9f5fd6090adab80ea81999e2fb0ae49
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/338569750
---
 pkgs/development/python-modules/cachier/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/cachier/default.nix b/pkgs/development/python-modules/cachier/default.nix
index cf13e7cf360f..5652f0b2230f 100644
--- a/pkgs/development/python-modules/cachier/default.nix
+++ b/pkgs/development/python-modules/cachier/default.nix
@@ -96,6 +96,9 @@ buildPythonPackage rec {
     export HOME="$(mktemp -d)"
   '';
 
+  # removes .dev0 from the METADATA version
+  env.RELEASING_PROCESS = "1";
+
   pythonImportsCheck = [ "cachier" ];
 
   meta = {
