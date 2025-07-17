From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pgvector: temporarily disable checkPhase
Date: Thu, 17 Jul 2025 09:42:44 +0000
Message-ID: <426048.patch.39767f902ebf@nixpkgs.nixlore.dev>
In-Reply-To: <426048@nixpkgs.nixlore.dev>
References: <426048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426048/commits/39767f902ebfc8ecd9722ee085cad51e0100aac7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's disable the checkPhase to unbreak the package and its dependencies
until https://github.com/NixOS/nixpkgs/pull/425384 is properly solved.
---
 pkgs/development/python-modules/pgvector/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pgvector/default.nix b/pkgs/development/python-modules/pgvector/default.nix
index cc604bc87997..377535d893c8 100644
--- a/pkgs/development/python-modules/pgvector/default.nix
+++ b/pkgs/development/python-modules/pgvector/default.nix
@@ -42,6 +42,10 @@ buildPythonPackage rec {
 
   dependencies = [ numpy ];
 
+  # Temporarily disabled until the following is solved:
+  # https://github.com/NixOS/nixpkgs/pull/425384
+  doCheck = false;
+
   nativeCheckInputs = [
     asyncpg
     django
