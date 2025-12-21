From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jellyfin: Add `versionCheckHook`
Date: Sun, 21 Dec 2025 10:36:17 +0000
Message-ID: <472929.patch.296269983c24@nixpkgs.nixlore.dev>
In-Reply-To: <472929@nixpkgs.nixlore.dev>
References: <472929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472929/commits/296269983c241e031c0d82840aa7f6fa31b0a45e
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/je/jellyfin/package.nix b/pkgs/by-name/je/jellyfin/package.nix
index f3be42112ee8..8692577f60bb 100644
--- a/pkgs/by-name/je/jellyfin/package.nix
+++ b/pkgs/by-name/je/jellyfin/package.nix
@@ -9,6 +9,7 @@
   freetype,
   jellyfin-web,
   sqlite,
+  versionCheckHook,
 }:
 
 buildDotnetModule rec {
@@ -43,6 +44,11 @@ buildDotnetModule rec {
     "--webdir=${jellyfin-web}/share/jellyfin-web"
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   passthru.tests = {
     smoke-test = nixosTests.jellyfin;
   };
