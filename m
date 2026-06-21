From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] terminal-notifier: enable __structuredAttrs
Date: Sun, 21 Jun 2026 10:41:21 +0000
Message-ID: <533878.patch.a0aad28918fe@nixpkgs.nixlore.dev>
In-Reply-To: <533878@nixpkgs.nixlore.dev>
References: <533878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533878/commits/a0aad28918fecd8591de21ecccda7cd15b02bd85
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nixpkgs manual makes __structuredAttrs the preferred default and
requires it for all new top-level packages, so enable it here too
(https://nixos.org/manual/nixpkgs/stable/#var-stdenv-__structuredAttrs).

Assisted-by: Claude Opus 4.8 (claude-opus-4-8)
---
 pkgs/by-name/te/terminal-notifier/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
index ee93c4297525..d9d53ba8c3cd 100644
--- a/pkgs/by-name/te/terminal-notifier/package.nix
+++ b/pkgs/by-name/te/terminal-notifier/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Hd9cI3R2nQK2deBb5CBYz4DTHAEcO4vzqtA5qZwa1Ao=";
   };
 
+  __structuredAttrs = true;
+
   strictDeps = true;
 
   nativeBuildInputs = [
