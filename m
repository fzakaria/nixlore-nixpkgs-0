From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oniguruma: enable strictDeps
Date: Tue, 11 Aug 2026 20:55:39 +0000
Message-ID: <551611.patch.4f4861721edc@nixpkgs.nixlore.dev>
In-Reply-To: <551611@nixpkgs.nixlore.dev>
References: <551611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551611/commits/4f4861721edc13534ec097b3ee05335618b686e1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oniguruma/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/on/oniguruma/package.nix b/pkgs/by-name/on/oniguruma/package.nix
index e0484a75461f..38fac4b1a6ae 100644
--- a/pkgs/by-name/on/oniguruma/package.nix
+++ b/pkgs/by-name/on/oniguruma/package.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
   outputBin = "dev"; # onig-config
 
   nativeBuildInputs = [ autoreconfHook ];
+
+  strictDeps = true;
+
   configureFlags = [ "--enable-posix-api=yes" ];
 
   meta = {
