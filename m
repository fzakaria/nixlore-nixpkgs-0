From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] ammonite: fill in meta
Date: Fri, 14 Aug 2026 21:04:37 +0000
Message-ID: <552781.patch.adbce88404ee@nixpkgs.nixlore.dev>
In-Reply-To: <552781@nixpkgs.nixlore.dev>
References: <552781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552781/commits/adbce88404ee295286cf3c6977cf29c4b9c63c34
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The launcher carries an appended jar, so sourceProvenance is
binaryBytecode rather than the fromSource default.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/development/tools/ammonite/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index f7e93450ad80..0548a017e514 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -186,8 +186,10 @@ let
           with a lot of ergonomic improvements and configurability
           that may be familiar to people coming from IDEs or other REPLs such as IPython or Zsh.
         '';
-        homepage = "https://github.com/com-lihaoyi/Ammonite";
+        homepage = "https://github.com/${owner}/${repo}";
+        changelog = "https://github.com/${owner}/${repo}/releases/tag/${version}";
         license = lib.licenses.mit;
+        sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
         mainProgram = "amm";
         maintainers = with lib.maintainers; [
           agilesteel
