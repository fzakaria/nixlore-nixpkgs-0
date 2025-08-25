From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.xgrammar: mark as broken on darwin
Date: Mon, 25 Aug 2025 00:11:57 +0000
Message-ID: <436613.patch.4b08c4e4e25c@nixpkgs.nixlore.dev>
In-Reply-To: <436613@nixpkgs.nixlore.dev>
References: <436613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436613/commits/4b08c4e4e25ccdc694fcbaae9e3c570e958b3563
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xgrammar/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/xgrammar/default.nix b/pkgs/development/python-modules/xgrammar/default.nix
index 16961ad77c19..c7f26b35eb41 100644
--- a/pkgs/development/python-modules/xgrammar/default.nix
+++ b/pkgs/development/python-modules/xgrammar/default.nix
@@ -95,5 +95,10 @@ buildPythonPackage rec {
     homepage = "https://xgrammar.mlc.ai";
     changelog = "https://github.com/mlc-ai/xgrammar/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
+    badPlatforms = [
+      # clang++: error: unsupported option '-ffat-lto-objects' for target 'arm64-apple-darwin'
+      # idem for 'x86_64-apple-darwin'
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 }
