From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] memtree: relax rich
Date: Wed, 07 Oct 2026 18:13:26 +0000
Message-ID: <571450.patch.604827fc7465@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/604827fc7465d645651ada44a4b1fd4eb13e9479
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtree/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/me/memtree/package.nix b/pkgs/by-name/me/memtree/package.nix
index e2a6728e4c48..5df0f8768ab6 100644
--- a/pkgs/by-name/me/memtree/package.nix
+++ b/pkgs/by-name/me/memtree/package.nix
@@ -20,6 +20,8 @@ python3Packages.buildPythonApplication rec {
     postFetch = "rm -r $out/.* $out/flake.* $out/bors.toml";
   };
 
+  pythonRelaxDeps = [ "rich" ];
+
   build-system = with python3Packages; [ poetry-core ];
 
   dependencies = with python3Packages; [ rich ];
