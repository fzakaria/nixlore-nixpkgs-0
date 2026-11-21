From: "ostermayer" <ostermayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nbxplorer: add updateScript
Date: Sat, 21 Nov 2026 13:46:51 +0000
Message-ID: <591317.patch.943cce9d43c3@nixpkgs.nixlore.dev>
In-Reply-To: <591317@nixpkgs.nixlore.dev>
References: <591317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591317/commits/943cce9d43c3ad79f56670d45b86b45a528592e8
X-GitHub-Login: ostermayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/nb/nbxplorer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nb/nbxplorer/package.nix b/pkgs/by-name/nb/nbxplorer/package.nix
index 98e424d4b126..bb4d6f37fcec 100644
--- a/pkgs/by-name/nb/nbxplorer/package.nix
+++ b/pkgs/by-name/nb/nbxplorer/package.nix
@@ -27,6 +27,8 @@ buildDotnetModule rec {
     mv $out/bin/{NBXplorer,nbxplorer} || :
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Minimalist UTXO tracker for HD Cryptocurrency Wallets";
     homepage = "https://github.com/btcpayserver/NBXplorer";
