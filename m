From: "Sh0rtRound" <97189175+Sh0rtRound-wq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-easy-search: init at 1.0.0
Date: Tue, 25 Aug 2026 18:42:49 +0000
Message-ID: <556487.patch.78b21af2e662@nixpkgs.nixlore.dev>
In-Reply-To: <556487@nixpkgs.nixlore.dev>
References: <556487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556487/commits/78b21af2e662fb479993d6a2bd9fc1279e98add1
X-GitHub-Login: Sh0rtRound-wq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-easy-search/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-easy-search/package.nix b/pkgs/by-name/ni/nix-easy-search/package.nix
index 1c5da3fbcddb..06225b41c230 100644
--- a/pkgs/by-name/ni/nix-easy-search/package.nix
+++ b/pkgs/by-name/ni/nix-easy-search/package.nix
@@ -1,4 +1,8 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
 
 buildGoModule rec {
   pname = "nix-easy-search";
@@ -13,6 +17,9 @@ buildGoModule rec {
 
   vendorHash = null;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   postInstall = ''
     mv $out/bin/nix-easy-search $out/bin/nes
   '';
