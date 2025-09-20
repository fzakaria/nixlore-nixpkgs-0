From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python3Packages.sat-tmp: Drop auto-added passthru.updateScript
Date: Sat, 20 Sep 2025 19:27:11 +0000
Message-ID: <444745.patch.373dbdcab5ad@nixpkgs.nixlore.dev>
In-Reply-To: <444745@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745/commits/373dbdcab5adaf196ce4df1118ad6f20c896eb2f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update doesn't handle mercurial sources.
---
 pkgs/development/python-modules/sat-tmp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/sat-tmp/default.nix b/pkgs/development/python-modules/sat-tmp/default.nix
index 569a8d042cf1..7ac981cfda2b 100644
--- a/pkgs/development/python-modules/sat-tmp/default.nix
+++ b/pkgs/development/python-modules/sat-tmp/default.nix
@@ -31,6 +31,9 @@ buildPythonPackage rec {
   # no pytest tests exist
   doCheck = false;
 
+  # Default-added updateScript doesn't handle Mercurial sources
+  passthru.updateScript = null;
+
   meta = {
     description = "Libervia temporary third party patches";
     longDescription = ''
