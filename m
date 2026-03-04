From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code-bin: disable installation checks
Date: Wed, 04 Mar 2026 12:25:44 +0000
Message-ID: <496548.patch.d866a5f122bf@nixpkgs.nixlore.dev>
In-Reply-To: <496548@nixpkgs.nixlore.dev>
References: <496548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496548/commits/d866a5f122bf5a4d35d1ec30e02134ae18bc8d39
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They result in a false positive message like this:

```
installMethod is native, but claude command not found at /home/.../.local/bin/claude
```
---
 pkgs/by-name/cl/claude-code-bin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/claude-code-bin/package.nix b/pkgs/by-name/cl/claude-code-bin/package.nix
index a00308dc633f..4d16fa39d8fd 100644
--- a/pkgs/by-name/cl/claude-code-bin/package.nix
+++ b/pkgs/by-name/cl/claude-code-bin/package.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram $out/bin/claude \
       --set DISABLE_AUTOUPDATER 1 \
       --set-default FORCE_AUTOUPDATE_PLUGINS 1 \
+      --set DISABLE_INSTALLATION_CHECKS 1 \
       --set USE_BUILTIN_RIPGREP 0 \
       --prefix PATH : ${
         lib.makeBinPath (
