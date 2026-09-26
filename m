From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] television: include bundled channels in package
Date: Sat, 26 Sep 2026 18:00:18 +0000
Message-ID: <567213.patch.0d6880f3b3e6@nixpkgs.nixlore.dev>
In-Reply-To: <567213@nixpkgs.nixlore.dev>
References: <567213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567213/commits/0d6880f3b3e6f7e36f1a01f3cfbaca4717aabd37
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/television/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
index 53347a79e8e5..18f26378ceb2 100644
--- a/pkgs/by-name/te/television/package.nix
+++ b/pkgs/by-name/te/television/package.nix
@@ -44,6 +44,9 @@ let
 
     postInstall = ''
       installManPage target/${stdenv.hostPlatform.rust.cargoShortTarget}/assets/tv.1
+
+      mkdir -p $out/share
+      cp -r cable $out/share/cable
     ''
     + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
       mkdir -p $out/share/television
