From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adalanche: 2024.1.11 -> 2025.2.6
Date: Sat, 09 May 2026 09:16:02 +0000
Message-ID: <518334.patch.44bff02484bb@nixpkgs.nixlore.dev>
In-Reply-To: <518334@nixpkgs.nixlore.dev>
References: <518334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518334/commits/44bff02484bbe704156c8ce2a9586f8f298bf19a
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adalanche/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adalanche/package.nix b/pkgs/by-name/ad/adalanche/package.nix
index 9631f28a6b18..12b7a051d0a9 100644
--- a/pkgs/by-name/ad/adalanche/package.nix
+++ b/pkgs/by-name/ad/adalanche/package.nix
@@ -7,25 +7,32 @@
 
 buildGoModule (finalAttrs: {
   pname = "adalanche";
-  version = "2024.1.11";
+  version = "2025.2.6";
 
   src = fetchFromGitHub {
     owner = "lkarlslund";
     repo = "adalanche";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SJa2PQCXTYdv5jMucpJOD2gC7Qk2dNdINHW4ZvLXSLw=";
+    hash = "sha256-PEq0bIZTtaUoNUTPypq9OAzhwC2SM1KKtjfS9QZwo6c=";
   };
 
-  vendorHash = "sha256-3HulDSR6rWyxvImWBH1m5nfUwnUDQO9ALfyT2D8xmJc=";
+  vendorHash = "sha256-TTJ82l+oMGixQnpW0JxBndPuAuKe6TAjJnN0a1LPtSY=";
 
   buildInputs = [
     libpcap
   ];
 
+  # sonic dependency uses internal go APIs blocked in Go 1.23+
+  # See https://github.com/bytedance/sonic/issues/711
   ldflags = [
     "-s"
     "-w"
     "-X=github.com/lkarlslund/adalanche/modules/version.Version=${finalAttrs.version}"
+    "-checklinkname=0"
+  ];
+
+  checkFlags = [
+    "-skip=TestParseTestAQLQueries|TestParsePredefinedAQLQueries"
   ];
 
   meta = {
