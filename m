From: "AI-George AI-Shammas" <ai-georgyo@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] ocamlPackages.rtop: keep a single output
Date: Sun, 27 Sep 2026 07:22:42 +0000
Message-ID: <567354.patch.11857f9801ef@nixpkgs.nixlore.dev>
In-Reply-To: <567354@nixpkgs.nixlore.dev>
References: <567354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567354/commits/11857f9801efd6f1babf990c12a12a18b3a70ac9
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The toplevel loads the rtop library at runtime, so the library can't be
split into a separate dev output without creating a reference cycle.

Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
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
