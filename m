From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.executorch: disable on Darwin
Date: Wed, 17 Dec 2025 03:30:28 +0000
Message-ID: <471546.patch.0aaf28fa51e7@nixpkgs.nixlore.dev>
In-Reply-To: <471546@nixpkgs.nixlore.dev>
References: <471546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471546/commits/0aaf28fa51e7e3dcee3c5853047df36f100532c8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/executorch/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/executorch/default.nix b/pkgs/development/python-modules/executorch/default.nix
index f75dd5dae36d..9013410fb89d 100644
--- a/pkgs/development/python-modules/executorch/default.nix
+++ b/pkgs/development/python-modules/executorch/default.nix
@@ -200,6 +200,8 @@ buildPythonPackage rec {
     badPlatforms = [
       # Many tests segfault. Supporting this platform will need additional work
       "aarch64-linux"
+      # Compilation errors on Darwin
+      lib.systems.inspect.patterns.isDarwin
     ];
   };
 }
