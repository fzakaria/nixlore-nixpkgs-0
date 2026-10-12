From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatgpt: use gitMinimal as fallback
Date: Mon, 12 Oct 2026 23:45:19 +0000
Message-ID: <573415.patch.11046c705049@nixpkgs.nixlore.dev>
In-Reply-To: <573415@nixpkgs.nixlore.dev>
References: <573415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573415/commits/11046c7050490d5f4aedb16bbda4248857ae1e83
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ch/chatgpt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index adb41649dc17..1672b22f4fb0 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -224,13 +224,13 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeBinPath [
           bubblewrap
           coreutils
-          gitMinimal
           lsb-release
           nodejs-slim
           nodejs-slim.npm
           xdg-utils
         ]
       } \
+      --suffix PATH : ${lib.makeBinPath [ gitMinimal ]} \
       --set-default CODEX_BROWSER_USE_NODE_PATH ${lib.getExe nodejs-slim} \
       --set-default NODE_REPL_NODE_PATH ${lib.getExe nodejs-slim} \
       ${lib.escapeShellArgs (
