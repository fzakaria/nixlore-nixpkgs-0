From: "Piyush Raj" <hello@piyushraj.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] obs-studio: set withAngleLibs on bundled CEF
Date: Thu, 08 Oct 2026 22:13:22 +0000
Message-ID: <571896.patch.ca8357c9d7d3@nixpkgs.nixlore.dev>
In-Reply-To: <571896@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896/commits/ca8357c9d7d37b18aee126839628ecbbd82427dd
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OBS's CEF 7871 still ships libEGL.so and libGLESv2.so.
---
 pkgs/applications/video/obs-studio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index ebc3a20b3b8d..14a4c5e5a1df 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -69,7 +69,7 @@ let
     attrs:
     attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
 
-  cef = cef-binary.overrideAttrs (
+  cef = (cef-binary.override { withAngleLibs = true; }).overrideAttrs (
     oldAttrs:
     let
       version = "7871";
