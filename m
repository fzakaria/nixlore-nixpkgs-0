From: "Adam Curtis" <adam.curtis.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitch-dl: use ffmpeg-headless
Date: Thu, 15 Oct 2026 00:38:59 +0000
Message-ID: <574207.patch.064f8b8808a9@nixpkgs.nixlore.dev>
In-Reply-To: <574207@nixpkgs.nixlore.dev>
References: <574207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574207/commits/064f8b8808a993c19e7c10bec4ca5760254635f5
X-GitHub-Login: kallisti-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twitch-dl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/twitch-dl/package.nix b/pkgs/by-name/tw/twitch-dl/package.nix
index f5767e4b5a8e..7013544f7bfd 100644
--- a/pkgs/by-name/tw/twitch-dl/package.nix
+++ b/pkgs/by-name/tw/twitch-dl/package.nix
@@ -4,7 +4,7 @@
   python3Packages,
   installShellFiles,
   scdoc,
-  ffmpeg,
+  ffmpeg-headless,
   writableTmpDirAsHomeHook,
 }:
 
@@ -63,7 +63,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "--prefix"
     "PATH"
     ":"
-    (lib.makeBinPath [ ffmpeg ])
+    (lib.makeBinPath [ ffmpeg-headless ])
   ];
 
   postInstall = ''
