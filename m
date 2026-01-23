From: "Sven van der Voort" <sven.vandervoort@stcorp.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixops_unstable_minimal: 1.7.0 (2024-02-28) -> 2.0.0 (2025-12-28)
Date: Fri, 23 Jan 2026 07:24:28 +0000
Message-ID: <482952.patch.88d5b48dd095@nixpkgs.nixlore.dev>
In-Reply-To: <482952@nixpkgs.nixlore.dev>
References: <482952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482952/commits/88d5b48dd09502f49afcf350bd450b742b099646
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1db736f11beac60ccae2d6d326cc0e60217c2dd6)
---
 .../applications/networking/cluster/nixops/unwrapped.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nixops/unwrapped.nix b/pkgs/applications/networking/cluster/nixops/unwrapped.nix
index af7184580820..ff61b3e6196d 100644
--- a/pkgs/applications/networking/cluster/nixops/unwrapped.nix
+++ b/pkgs/applications/networking/cluster/nixops/unwrapped.nix
@@ -14,20 +14,17 @@
 
 buildPythonApplication rec {
   pname = "nixops";
-  version = "1.7-unstable-2024-02-28";
+  version = "2.0.0-unstable-2025-12-28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "nixops";
-    rev = "08feccb14074c5434f3e483d19a7f7d9bfcdb669";
-    hash = "sha256-yWeF5apQJdChjYVSOyH6LYjJYGa1RL68LRHrSgZ9l8U=";
+    rev = "fd4b8031dbaf753545188b7c380194e47604dbac";
+    hash = "sha256-BYCCULov1/Mu5Tp4N1voQFPVWsWVyKhlQoH+I7IJnuE=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail \
-      'include = ["nix/*.nix", "nixops/py.typed" ]' \
-      'include = [ { path = "nix/*.nix", format = "wheel" }, { path = "nixops/py.typed", format = "wheel" } ]'
     substituteInPlace nixops/args.py --replace-fail "@version@" "${version}-pre-${
       lib.substring 0 7 src.rev or "dirty"
     }"
