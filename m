From: "AI-George AI-Shammas" <ai-georgyo@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] why3find: keep a single output
Date: Sun, 27 Sep 2026 07:22:45 +0000
Message-ID: <567354.patch.f57121178d07@nixpkgs.nixlore.dev>
In-Reply-To: <567354@nixpkgs.nixlore.dev>
References: <567354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567354/commits/f57121178d07a28dbb984b8e23b2bc51e18d0a99
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why3find looks up its dune-site locations in its library directory at
runtime, so the library can't be split into a separate dev output
without creating a reference cycle.

Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/wh/why3find/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wh/why3find/package.nix b/pkgs/by-name/wh/why3find/package.nix
index e9761f556ee8..edb4f1cbd485 100644
--- a/pkgs/by-name/wh/why3find/package.nix
+++ b/pkgs/by-name/wh/why3find/package.nix
@@ -12,6 +12,10 @@ ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "why3find";
   version = "1.3.0";
 
+  # why3find looks up its dune-site locations in its library directory at
+  # runtime, so the library can't be split into a separate "dev" output.
+  outputs = [ "out" ];
+
   src = fetchFromGitLab {
     domain = "git.frama-c.com";
     owner = "pub";
