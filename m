From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] hednsextractor: drop
Date: Mon, 25 May 2026 08:25:01 +0000
Message-ID: <523922.patch.5943644ff639@nixpkgs.nixlore.dev>
In-Reply-To: <523922@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922/commits/5943644ff6390656768f8e00d73fa949c16d9ba5
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

old repo: https://github.com/HuntDownProject/HEDnsExtractor
---
 pkgs/by-name/he/hednsextractor/package.nix | 33 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 2 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/he/hednsextractor/package.nix

diff --git a/pkgs/by-name/he/hednsextractor/package.nix b/pkgs/by-name/he/hednsextractor/package.nix
deleted file mode 100644
index 26eb0985b2d3..000000000000
--- a/pkgs/by-name/he/hednsextractor/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "hednsextractor";
-  version = "1.0.7";
-
-  src = fetchFromGitHub {
-    owner = "HuntDownProject";
-    repo = "HEDnsExtractor";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Uj5TNQ+X0+ip1DcLanMmFzr5ROuXhuZJSPF9tile+ZQ=";
-  };
-
-  vendorHash = "sha256-8yD/yHSqesyS71YeRBv4ARyXyIbTcan7YjBeKBrg0Vc=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    description = "Tool suite for hunting suspicious targets, expose domains and phishing discovery";
-    homepage = "https://github.com/HuntDownProject/HEDnsExtractor";
-    changelog = "https://github.com/HuntDownProject/HEDnsExtractor/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "hednsextractor";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0f08f2132383..ad6facf142eb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1224,6 +1224,7 @@ mapAliases {
   haxe_4_1 = throw "'haxe_4_1' has been removed as it reached its end of life. Migrate to 'haxe_4_3'.";
   haxor-news = throw "'haxor-news' has been removed as it is unmaintained"; # Added 2026-06-16
   hdhomerun-config-gui = throw "'hdhomerun-config-gui' has been removed as its support was discontinued: https://forum.silicondust.com/forum/viewtopic.php?p=399766#p399766"; # Added 2026-08-30
+  hednsextractor = throw "'hednsextractor' is unmaintained and has been removed"; # Added 2026-05-25
   helix-gpt = throw "helix-gpt was deprecated in January 2026 and has been since removed"; # Added 2026-02-05
   heptabase = throw "'heptabase' bas been removed due to lack of maintenance."; # Added 2026-05-31
   hexchat = throw "'hexchat' has been removed due to being archived upstream and relying on gtk2."; # Added 2026-07-28
