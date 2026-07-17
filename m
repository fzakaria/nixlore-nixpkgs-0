From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gram: fix darwin build
Date: Fri, 17 Jul 2026 15:11:00 +0000
Message-ID: <542977.patch.78e61f689fb0@nixpkgs.nixlore.dev>
In-Reply-To: <542977@nixpkgs.nixlore.dev>
References: <542977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542977/commits/78e61f689fb0afadfa61d01e06696abf8346724e
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to the build failure we had on zed-editor, git must be in the
build inputs to ensure the link is not considered broken in fixup.
---
 pkgs/by-name/gr/gram/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gr/gram/package.nix b/pkgs/by-name/gr/gram/package.nix
index 894b90cddfc5..2f860f540a62 100644
--- a/pkgs/by-name/gr/gram/package.nix
+++ b/pkgs/by-name/gr/gram/package.nix
@@ -80,6 +80,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     fontconfig
     libxcb
     libxkbcommon
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    git
   ];
 
   cargoBuildFlags = [
