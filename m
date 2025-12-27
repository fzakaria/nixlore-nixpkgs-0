From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nom: fix build on darwin
Date: Sat, 27 Dec 2025 04:01:14 +0000
Message-ID: <474494.patch.03e6763301ae@nixpkgs.nixlore.dev>
In-Reply-To: <474494@nixpkgs.nixlore.dev>
References: <474494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474494/commits/03e6763301ae51bef05a24d794250e5a758590a3
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nom/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/no/nom/package.nix b/pkgs/by-name/no/nom/package.nix
index 032529630b86..8766afcc859a 100644
--- a/pkgs/by-name/no/nom/package.nix
+++ b/pkgs/by-name/no/nom/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
@@ -21,6 +22,9 @@ buildGoModule rec {
     "-X 'main.version=${version}'"
   ];
 
+  # only run xdg-specific test on linux
+  checkFlags = lib.optional stdenv.hostPlatform.isDarwin "-skip=^TestNewDefaultWithXDGConfigHome$";
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
