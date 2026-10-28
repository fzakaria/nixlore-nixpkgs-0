From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] silverbullet: compile with CLI
Date: Wed, 28 Oct 2026 22:31:01 +0000
Message-ID: <580259.patch.f656ef56804c@nixpkgs.nixlore.dev>
In-Reply-To: <580259@nixpkgs.nixlore.dev>
References: <580259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580259/commits/f656ef56804c453d3041ebe390cb7940880bf64b
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rewritten from go to Rust. Reflect that in this package.
---
 pkgs/by-name/si/silverbullet/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
index 2dbd9bb2619e..46f9470a6bee 100644
--- a/pkgs/by-name/si/silverbullet/package.nix
+++ b/pkgs/by-name/si/silverbullet/package.nix
@@ -23,6 +23,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoBuildFlags = [
     "-p"
     "silverbullet"
+    "-p"
+    "sb"
   ];
   cargoTestFlags = finalAttrs.cargoBuildFlags;
 
