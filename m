From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpdris2-rs: add updateScript
Date: Sun, 21 Sep 2025 08:56:09 +0000
Message-ID: <444909.patch.7c36d21f33f0@nixpkgs.nixlore.dev>
In-Reply-To: <444909@nixpkgs.nixlore.dev>
References: <444909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444909/commits/7c36d21f33f0c4eb878520f3eac78387ff4c17f0
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpdris2-rs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mp/mpdris2-rs/package.nix b/pkgs/by-name/mp/mpdris2-rs/package.nix
index 1615412a4ad9..96f7beee7611 100644
--- a/pkgs/by-name/mp/mpdris2-rs/package.nix
+++ b/pkgs/by-name/mp/mpdris2-rs/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mpdris2-rs";
@@ -23,6 +24,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 misc/mpdris2-rs.service -t $out/lib/systemd/user
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Exposing MPRIS V2.2 D-Bus interface for MPD";
     longDescription = ''
