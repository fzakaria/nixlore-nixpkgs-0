From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blivet: use GIRepository 3.0, fix prepend_search_path call
Date: Fri, 14 Nov 2025 21:54:18 +0000
Message-ID: <461722.patch.1e7226d9cdf5@nixpkgs.nixlore.dev>
In-Reply-To: <461722@nixpkgs.nixlore.dev>
References: <461722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461722/commits/1e7226d9cdf5c439d0a918ff8e24b5d68613a8a7
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blivet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
index 623b61520354..dd433a46b892 100644
--- a/pkgs/development/python-modules/blivet/default.nix
+++ b/pkgs/development/python-modules/blivet/default.nix
@@ -51,9 +51,9 @@ buildPythonPackage rec {
         --replace \
           'gi.require_version("BlockDev",' \
           'import gi.repository
-    gi.require_version("GIRepository", "2.0")
+    gi.require_version("GIRepository", "3.0")
     from gi.repository import GIRepository
-    GIRepository.Repository.prepend_search_path("${libblockdev}/lib/girepository-1.0")
+    GIRepository.Repository.dup_default().prepend_search_path("${libblockdev}/lib/girepository-1.0")
     gi.require_version("BlockDev",'
     done
   '';
