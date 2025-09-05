From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] baikal: use finalAttrs
Date: Fri, 05 Sep 2025 09:27:56 +0000
Message-ID: <440370.patch.8844d2465153@nixpkgs.nixlore.dev>
In-Reply-To: <440370@nixpkgs.nixlore.dev>
References: <440370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440370/commits/8844d2465153fc047f28a97224fe98a632f9d9d1
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/baikal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/baikal/package.nix b/pkgs/by-name/ba/baikal/package.nix
index da22506b0ba1..32213d3922ff 100644
--- a/pkgs/by-name/ba/baikal/package.nix
+++ b/pkgs/by-name/ba/baikal/package.nix
@@ -3,13 +3,13 @@
   fetchFromGitHub,
   lib,
 }:
-php.buildComposerProject2 rec {
+php.buildComposerProject2 (finalAttrs: {
   pname = "baikal";
   version = "0.10.1";
   src = fetchFromGitHub {
     owner = "sabre-io";
     repo = "Baikal";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-YQQwTdwfHQZdUhO5HbScj/Bl8ype7TtPI3lHjvz2k04=";
   };
   # It doesn't provide a composer.lock file, we have to generate manually.
@@ -22,4 +22,4 @@ php.buildComposerProject2 rec {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ wrvsrx ];
   };
-}
+})
