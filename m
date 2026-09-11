From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] proxyman: use _7zz unpack hook
Date: Fri, 11 Sep 2026 02:41:01 +0000
Message-ID: <562093.patch.de6b0d4ffc9c@nixpkgs.nixlore.dev>
In-Reply-To: <562093@nixpkgs.nixlore.dev>
References: <562093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562093/commits/de6b0d4ffc9c16f36458f614bc7b47171e89de08
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The _7zz unpack hook now passes -sns- -snld by default.
---
 pkgs/by-name/pr/proxyman/darwin.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pr/proxyman/darwin.nix b/pkgs/by-name/pr/proxyman/darwin.nix
index e56e0f85f383..fc9d0f1f8059 100644
--- a/pkgs/by-name/pr/proxyman/darwin.nix
+++ b/pkgs/by-name/pr/proxyman/darwin.nix
@@ -23,8 +23,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
-  unpackCmd = "7zz x -snld -xr'!*:com.apple.*' $curSrc";
-
   installPhase = ''
     runHook preInstall
 
