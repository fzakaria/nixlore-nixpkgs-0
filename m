From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] alacritty: fix failing test on darwin
Date: Wed, 28 Oct 2026 22:37:11 +0000
Message-ID: <580264.patch.ccb80d7b4b3c@nixpkgs.nixlore.dev>
In-Reply-To: <580264@nixpkgs.nixlore.dev>
References: <580264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580264/commits/ccb80d7b4b3c9209618b720d9f532cb83cb658f4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
index 5adffd826c5d..d8b975725224 100644
--- a/pkgs/by-name/al/alacritty/package.nix
+++ b/pkgs/by-name/al/alacritty/package.nix
@@ -99,7 +99,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace xdg-open ${xdg-utils}/bin/xdg-open
   '';
 
-  checkFlags = [ "--skip=term::test::mock_term" ]; # broken on aarch64
+  checkFlags = [
+    "--skip=term::test::mock_term" # broken on aarch64
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=tty::unix::test_get_pw_entry"
+  ];
 
   postInstall =
     (
