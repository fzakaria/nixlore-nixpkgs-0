From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/82] dockutil: use `swiftpmBinPath`
Date: Wed, 14 Oct 2026 12:58:16 +0000
Message-ID: <574002.patch.310e845ac7e1@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/310e845ac7e18ddb942e797ef298d43ae92b2681
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The location of build artifacts differs depending on whether SwiftPM is
using its native engine or Swift Build. Since Swift Build is the default
in SwiftPM 6.4, that breaks packages relying on the old layout.
---
 pkgs/by-name/do/dockutil/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dockutil/package.nix b/pkgs/by-name/do/dockutil/package.nix
index e9ee0e77057f..d573cf585df6 100644
--- a/pkgs/by-name/do/dockutil/package.nix
+++ b/pkgs/by-name/do/dockutil/package.nix
@@ -58,7 +58,7 @@ let
 
     installPhase = ''
       runHook preInstall
-      install -Dm755 .build/${stdenv.hostPlatform.darwinArch}-apple-macosx/release/dockutil -t $out/bin
+      install -Dm755 $(swiftpmBinPath)/dockutil -t $out/bin
       runHook postInstall
     '';
   });
