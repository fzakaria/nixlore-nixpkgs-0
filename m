From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] python3.pkgs.requests-ratelimiter: 0.8.0 -> 0.9.0
Date: Sun, 08 Feb 2026 09:02:58 +0000
Message-ID: <488256.patch.e3e76c1cfe0a@nixpkgs.nixlore.dev>
In-Reply-To: <488256@nixpkgs.nixlore.dev>
References: <488256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488256/commits/e3e76c1cfe0a48d0ff90493c01afbcd6d42ea74a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JWCook/requests-ratelimiter/compare/v0.8.0...v0.9.0

Changelog: https://github.com/JWCook/requests-ratelimiter/blob/refs/tags/v0.9.0/HISTORY.md
---
 .../python-modules/requests-ratelimiter/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/requests-ratelimiter/default.nix b/pkgs/development/python-modules/requests-ratelimiter/default.nix
index 08da327b0acd..cecee5a35e69 100644
--- a/pkgs/development/python-modules/requests-ratelimiter/default.nix
+++ b/pkgs/development/python-modules/requests-ratelimiter/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "requests-ratelimiter";
-  version = "0.8.0";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JWCook";
     repo = "requests-ratelimiter";
     tag = "v${version}";
-    hash = "sha256-/fyZ+fjboAw97FPI6TgcjHRUAJbdNomvh7xJqTrTmuY=";
+    hash = "sha256-jmHXD3UJwzZSLXS7NXvCM/+lOFreSqb1QIl/jvO8lWc=";
   };
 
   build-system = [ hatchling ];
@@ -39,7 +39,7 @@ buildPythonPackage rec {
 
   meta = {
     # https://github.com/JWCook/requests-ratelimiter/issues/78
-    broken = lib.versionAtLeast pyrate-limiter.version "3";
+    broken = lib.versionOlder pyrate-limiter.version "4";
     description = "Module for rate-limiting for requests";
     homepage = "https://github.com/JWCook/requests-ratelimiter";
     changelog = "https://github.com/JWCook/requests-ratelimiter/blob/${src.tag}/HISTORY.md";
