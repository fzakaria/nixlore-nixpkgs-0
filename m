From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhcpcd: require the expected hook interpreter substitution
Date: Sat, 24 Oct 2026 01:26:00 +0000
Message-ID: <578123.patch.01609680cdd1@nixpkgs.nixlore.dev>
In-Reply-To: <578123@nixpkgs.nixlore.dev>
References: <578123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578123/commits/01609680cdd16d5f1dfa162e2824a8b16a5bb05d
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use substituteInPlace's replace-fail mode for the hook interpreter so a changed template fails explicitly instead of silently skipping the replacement.

Validation: the native build passed and the installed hook uses the expected interpreter.

Assisted-by: OpenAI Codex (GPT-6 Astra)
Assisted-by: OpenAI Codex (GPT-6 Luna)
---
 pkgs/by-name/dh/dhcpcd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dh/dhcpcd/package.nix b/pkgs/by-name/dh/dhcpcd/package.nix
index b7ef86a31b75..0c34c995f47d 100644
--- a/pkgs/by-name/dh/dhcpcd/package.nix
+++ b/pkgs/by-name/dh/dhcpcd/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteInPlace hooks/dhcpcd-run-hooks.in --replace /bin/sh ${runtimeShell}
+    substituteInPlace hooks/dhcpcd-run-hooks.in --replace-fail /bin/sh ${runtimeShell}
   '';
 
   configureFlags = [
