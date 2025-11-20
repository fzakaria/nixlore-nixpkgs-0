From: "ljxfstorm" <ljxf.storm@live.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gemini-cli-bin: disable auto-update by default
Date: Thu, 20 Nov 2025 13:23:38 +0000
Message-ID: <463475.patch.0f49cac57dde@nixpkgs.nixlore.dev>
In-Reply-To: <463475@nixpkgs.nixlore.dev>
References: <463475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463475/commits/0f49cac57dde57081be4d9a5ad86557ff34185ed
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aleksana <me@aleksana.moe>
---
 pkgs/by-name/ge/gemini-cli-bin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
index 240d1444418f..b87aef708e3f 100644
--- a/pkgs/by-name/ge/gemini-cli-bin/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-bin/package.nix
@@ -25,6 +25,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     install -D "$src" "$out/bin/gemini"
+    sed -i '/disableAutoUpdate: {/,/}/ s/default: false/default: true/' "$out/bin/gemini"
 
     runHook postInstall
   '';
