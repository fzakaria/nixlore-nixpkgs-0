From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-meta: remove support for meta.tests
Date: Thu, 29 Jan 2026 20:50:29 +0000
Message-ID: <485131.patch.d2e3007a3813@nixpkgs.nixlore.dev>
In-Reply-To: <485131@nixpkgs.nixlore.dev>
References: <485131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485131/commits/d2e3007a38133da260ecbe28bf383bdf9cbe0751
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this nerver worked as meta can not contain derivations
and this required the tests to be derivations
lets just not allow this.

Also tests now days are set in passthru.tests,
so even if it would work, we are already using a diffrent convention.

This was introduced in https://github.com/NixOS/nixpkgs/pull/44439
Allowing derivations in meta issue https://github.com/NixOS/nix/issues/2532
---
 pkgs/stdenv/generic/check-meta.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index ae868ab14ac1..4f314801a749 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -373,15 +373,6 @@ let
       unfree = bool;
       unsupported = bool;
       insecure = bool;
-      tests = {
-        name = "test";
-        verify =
-          x:
-          x == { }
-          ||
-            # Accept {} for tests that are unsupported
-            (isDerivation x && x ? meta.timeout);
-      };
       timeout = int;
       knownVulnerabilities = listOf str;
       badPlatforms = platforms;
