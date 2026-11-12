From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] webhook: fix test instead of disabling checks alltogether
Date: Thu, 12 Nov 2026 17:32:17 +0000
Message-ID: <587276.patch.41a8e01debb8@nixpkgs.nixlore.dev>
In-Reply-To: <587276@nixpkgs.nixlore.dev>
References: <587276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587276/commits/41a8e01debb80178df8b0e7489172e6b37b368f6
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webhook/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webhook/package.nix b/pkgs/by-name/we/webhook/package.nix
index fc57f22df329..9c52f1c3f054 100644
--- a/pkgs/by-name/we/webhook/package.nix
+++ b/pkgs/by-name/we/webhook/package.nix
@@ -16,12 +16,15 @@ buildGoModule (finalAttrs: {
     hash = "sha256-P+uLVv0YMlTXrbWVapXRXc+VvQZxUiimLG0EX9tDxpM=";
   };
 
+  postPatch = ''
+    substituteInPlace webhook_test.go \
+      --replace-fail '/bin/echo' 'echo'
+  '';
+
   vendorHash = null;
 
   subPackages = [ "." ];
 
-  doCheck = false;
-
   passthru.tests = { inherit (nixosTests) webhook; };
 
   meta = {
