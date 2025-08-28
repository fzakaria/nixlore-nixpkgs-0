From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-on-whales: remove unused dependencies
Date: Thu, 28 Aug 2025 19:08:52 +0000
Message-ID: <437995.patch.6c2fb66f4c7c@nixpkgs.nixlore.dev>
In-Reply-To: <437995@nixpkgs.nixlore.dev>
References: <437995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437995/commits/6c2fb66f4c7c75c3a825d00aa3cfbd594206cb55
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 2024-10-13, `typer`, `tqdm`, and `requests` are no longer required [1].
Removing them reduces the closure size of python-on-whales.
This drops most of tkinter's reverse dependencies,
and may even make it not be a mass-rebuild.

[1] https://github.com/gabrieldemarmiesse/python-on-whales/pull/633
---
 .../development/python-modules/python-on-whales/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-on-whales/default.nix b/pkgs/development/python-modules/python-on-whales/default.nix
index 9b917d59b2ba..f7634cad9267 100644
--- a/pkgs/development/python-modules/python-on-whales/default.nix
+++ b/pkgs/development/python-modules/python-on-whales/default.nix
@@ -8,9 +8,6 @@
 
   # dependencies
   pydantic,
-  requests,
-  tqdm,
-  typer,
 }:
 
 buildPythonPackage rec {
@@ -29,9 +26,6 @@ buildPythonPackage rec {
 
   dependencies = [
     pydantic
-    requests
-    tqdm
-    typer
   ];
 
   doCheck = false; # majority of tests require Docker and/or network access
