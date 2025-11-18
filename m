From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] breitbandmessung: add `sourceRoot` for darwin
Date: Tue, 18 Nov 2025 21:56:51 +0000
Message-ID: <463007.patch.87ce7627d994@nixpkgs.nixlore.dev>
In-Reply-To: <463007@nixpkgs.nixlore.dev>
References: <463007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463007/commits/87ce7627d994cee49891dc8f2e65deb41fb9ef19
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: `unpacker produced multiple directories`
(cherry picked from commit 10634b03f176c761701b520951130f48b5dee5b6)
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
