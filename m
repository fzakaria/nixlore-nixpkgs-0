From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiothekar: remove version test
Date: Mon, 11 Aug 2025 16:21:09 +0000
Message-ID: <432862.patch.7e4648b7909a@nixpkgs.nixlore.dev>
In-Reply-To: <432862@nixpkgs.nixlore.dev>
References: <432862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432862/commits/7e4648b7909a8dbe7b0a717f31a54510a6a63af9
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

audiothekar-cli is a TUI which doesn't seem to support a --version flag.

Currently the test fails in the sandbox because it's trying to connect
to a server on the internet.
---
 pkgs/by-name/au/audiothekar/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/au/audiothekar/package.nix b/pkgs/by-name/au/audiothekar/package.nix
index 38fdbf9e1110..a653cf0324ec 100644
--- a/pkgs/by-name/au/audiothekar/package.nix
+++ b/pkgs/by-name/au/audiothekar/package.nix
@@ -38,10 +38,6 @@ buildDotnetModule rec {
 
   passthru = {
     updateScript = ./update.sh;
-    tests.version = testers.testVersion {
-      package = audiothekar;
-      command = "audiothekar-cli --version";
-    };
   };
 
   meta = with lib; {
