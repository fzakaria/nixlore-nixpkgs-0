From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/27] ocamlPackages.rtop: keep a single output
Date: Sun, 27 Sep 2026 09:38:13 +0000
Message-ID: <567406.patch.113ddfafe81f@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/113ddfafe81f2a0a2b26cb0e039b911d3fd4e68c
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The toplevel loads the rtop library at runtime, so the library can't be
split into a separate dev output without creating a reference cycle.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 pkgs/development/compilers/reason/rtop.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/reason/rtop.nix b/pkgs/development/compilers/reason/rtop.nix
index de47bcdad854..12eea945b05c 100644
--- a/pkgs/development/compilers/reason/rtop.nix
+++ b/pkgs/development/compilers/reason/rtop.nix
@@ -8,6 +8,11 @@
 
 buildDunePackage {
   pname = "rtop";
+
+  # The toplevel loads the rtop library at runtime,
+  # so the library can't be split into a separate "dev" output.
+  outputs = [ "out" ];
+
   inherit (reason) version src;
 
   nativeBuildInputs = [
