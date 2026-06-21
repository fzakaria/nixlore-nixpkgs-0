From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] terminal-notifier: enable strictDeps
Date: Sun, 21 Jun 2026 10:41:20 +0000
Message-ID: <533878.patch.6271732ab9a3@nixpkgs.nixlore.dev>
In-Reply-To: <533878@nixpkgs.nixlore.dev>
References: <533878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533878/commits/6271732ab9a353ef295880e2e9fd1ba182318ea5
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-vet requires strictDeps for all new top-level packages, so
enable it here too
(https://github.com/NixOS/nixpkgs-vet/blob/main/src/problem/npv_164.rs).

Assisted-by: Claude Code (Claude Fable 5)
---
 pkgs/by-name/te/terminal-notifier/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
index 59cd6469b99d..ee93c4297525 100644
--- a/pkgs/by-name/te/terminal-notifier/package.nix
+++ b/pkgs/by-name/te/terminal-notifier/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Hd9cI3R2nQK2deBb5CBYz4DTHAEcO4vzqtA5qZwa1Ao=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     ibtool
     makeBinaryWrapper
