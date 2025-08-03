From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] breitbandmessung: add `sourceRoot` for darwin
Date: Sun, 03 Aug 2025 13:29:01 +0000
Message-ID: <430640.patch.10634b03f176@nixpkgs.nixlore.dev>
In-Reply-To: <430640@nixpkgs.nixlore.dev>
References: <430640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430640/commits/10634b03f176c761701b520951130f48b5dee5b6
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: `unpacker produced multiple directories`
---
 pkgs/by-name/br/breitbandmessung/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/br/breitbandmessung/package.nix b/pkgs/by-name/br/breitbandmessung/package.nix
index 938e069e5f61..b3ccb9b1ca05 100644
--- a/pkgs/by-name/br/breitbandmessung/package.nix
+++ b/pkgs/by-name/br/breitbandmessung/package.nix
@@ -62,6 +62,8 @@ let
 
         nativeBuildInputs = [ undmg ];
 
+        sourceRoot = "Breitbandmessung.app";
+
         installPhase = ''
           runHook preInstall
           mkdir -p $out/Applications/Breitbandmessung.app
