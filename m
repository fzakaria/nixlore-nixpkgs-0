From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.primp: migrate pytestFlagsArray to pytestFlags to fix build failure
Date: Fri, 01 May 2026 13:30:55 +0000
Message-ID: <515480.patch.d3fd387062b6@nixpkgs.nixlore.dev>
In-Reply-To: <515480@nixpkgs.nixlore.dev>
References: <515480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515480/commits/d3fd387062b6136877451839e42f3584b4e18561
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/primp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
index d5fc8ca591fc..6847bcfaea2d 100644
--- a/pkgs/development/python-modules/primp/default.nix
+++ b/pkgs/development/python-modules/primp/default.nix
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
   ];
   # pytest runs from the source root but asyncio_mode=auto is configured in
   # crates/primp-python/pyproject.toml, which pytest doesn't pick up from there
-  pytestFlagsArray = [
+  pytestFlags = [
     "-o"
     "asyncio_mode=auto"
   ];
