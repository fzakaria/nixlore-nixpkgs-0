From: "DNKYr" <dnkyr2007@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ani-cli: 4.11 -> 4.14
Date: Fri, 01 May 2026 16:36:30 +0000
Message-ID: <515533.patch.94d2aeb5f578@nixpkgs.nixlore.dev>
In-Reply-To: <515533@nixpkgs.nixlore.dev>
References: <515533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515533/commits/94d2aeb5f57840300cbb97a151e87f42d4cf7374
X-GitHub-Login: DNKYr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ani-cli/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ani-cli/package.nix b/pkgs/by-name/an/ani-cli/package.nix
index 58dcf2ddb4ec..23e5fe0ca64f 100644
--- a/pkgs/by-name/an/ani-cli/package.nix
+++ b/pkgs/by-name/an/ani-cli/package.nix
@@ -14,6 +14,7 @@
   mpv,
   vlc,
   iina,
+  openssl,
   withMpv ? true,
   withVlc ? false,
   withIina ? false,
@@ -27,13 +28,13 @@ in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ani-cli";
-  version = "4.11";
+  version = "4.14";
 
   src = fetchFromGitHub {
     owner = "pystardust";
     repo = "ani-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gQprGtKXXpDm66dFWsrriL4G0NPav+nqm8T6wkdbgk8=";
+    hash = "sha256-OyCKDN89sBz59+3JncMDyNOq8UMqqjara+A0Owo3oko=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -44,6 +45,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     fzf
     ffmpeg
     aria2
+    openssl
   ]
   ++ lib.optional chromecastSupport catt
   ++ lib.optional syncSupport syncplay;
