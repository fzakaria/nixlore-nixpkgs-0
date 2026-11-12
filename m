From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] webhook: enable structuredAttrs
Date: Thu, 12 Nov 2026 17:32:20 +0000
Message-ID: <587276.patch.681f50b062b1@nixpkgs.nixlore.dev>
In-Reply-To: <587276@nixpkgs.nixlore.dev>
References: <587276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587276/commits/681f50b062b10219c365339639697f74ad9e3ae7
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webhook/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/we/webhook/package.nix b/pkgs/by-name/we/webhook/package.nix
index fd02d62a99ad..7c08e27406cc 100644
--- a/pkgs/by-name/we/webhook/package.nix
+++ b/pkgs/by-name/we/webhook/package.nix
@@ -17,6 +17,8 @@ buildGoModule (finalAttrs: {
     hash = "sha256-P+uLVv0YMlTXrbWVapXRXc+VvQZxUiimLG0EX9tDxpM=";
   };
 
+  __structuredAttrs = true;
+
   postPatch = ''
     substituteInPlace webhook_test.go \
       --replace-fail '/bin/echo' 'echo'
