From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: add a `slim` passthru helper
Date: Wed, 25 Mar 2026 10:52:32 +0000
Message-ID: <503326.patch.e28e70fb45c4@nixpkgs.nixlore.dev>
In-Reply-To: <503326@nixpkgs.nixlore.dev>
References: <503326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503326/commits/e28e70fb45c4b5d471c3eb9cde2a96b16852b328
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md   | 2 +-
 pkgs/development/web/nodejs/nodejs.nix | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 54c1f3d750c5..f5d0b8428a15 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -291,7 +291,7 @@ gnuradioMinimal.override {
 
 - `nodejs-slim` no longer exposes a `corepack` executable, it has been moved to an ad-hoc output; to restore the previous behavior, `nodejs-slim.corepack` must be explicitely included.
 
-- `nodejs` is now a simple wrapper for `nodejs-slim`+`nodejs-slim.npm`+`nodejs-slim.corepack`, meaning it is no longer possible to reference or override its attributes or outputs (e.g. `nodejs.libv8` must be replaced with `nodejs-slim.libv8`, `nodejs.nativeBuildInputs` with `nodejs-slim.nativeBuildInputs`, etc.).
+- `nodejs` is now a simple wrapper for `nodejs-slim`+`nodejs-slim.npm`+`nodejs-slim.corepack`, meaning it is no longer possible to reference or override its attributes or outputs (e.g. `nodejs.libv8` must be replaced with `nodejs-slim.libv8` or `nodejs.slim.libv8`, `nodejs_22.nativeBuildInputs` with `nodejs-slim_22.nativeBuildInputs` or `nodejs_22.slim.nativeBuildInputs`, etc.).
 
 - `mold` is now wrapped by default.
 
diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 09df27d56b1e..c205dcff5a42 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -630,6 +630,7 @@ let
         done
       '';
 
+      passthru.slim = self;
       passthru.tests = {
         version = testers.testVersion {
           package = self;
