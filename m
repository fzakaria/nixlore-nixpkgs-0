From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] askalono: add updateScript
Date: Tue, 10 Nov 2026 14:26:58 +0000
Message-ID: <586147.patch.4f93824fa133@nixpkgs.nixlore.dev>
In-Reply-To: <586147@nixpkgs.nixlore.dev>
References: <586147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586147/commits/4f93824fa133aa727fa0a2f7bed1b051819c1568
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/as/askalono/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/as/askalono/package.nix b/pkgs/by-name/as/askalono/package.nix
index 8d8278d9b63d..c08538d5b12d 100644
--- a/pkgs/by-name/as/askalono/package.nix
+++ b/pkgs/by-name/as/askalono/package.nix
@@ -4,6 +4,7 @@
   fetchCrate,
   pkg-config,
   zstd,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,6 +23,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ zstd ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tool to detect open source licenses from texts";
     homepage = "https://github.com/jpeddicord/askalono";
