From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] memtree: relax rich
Date: Tue, 18 Aug 2026 19:12:41 +0000
Message-ID: <554025.patch.2e5f1327b930@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/2e5f1327b930d1f7588c56427fe430be4f199c42
X-GitHub-Login: dotlambda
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
