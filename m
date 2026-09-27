From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/27] why3find: keep a single output
Date: Sun, 27 Sep 2026 09:38:15 +0000
Message-ID: <567406.patch.6119888bd516@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/6119888bd516439359d5990a82d079eb20a6dc1f
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why3find looks up its dune-site locations in its library directory at
runtime, so the library can't be split into a separate dev output
without creating a reference cycle.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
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
