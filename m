From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/31] anarchism: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:22:46 +0000
Message-ID: <516135.patch.5b3a5ea6bbde@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/5b3a5ea6bbdeeda3b4652f0ba6f7d58cbe83ca9c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anarchism/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anarchism/package.nix b/pkgs/by-name/an/anarchism/package.nix
index c4b12ca509f5..b334f6a4a3a5 100644
--- a/pkgs/by-name/an/anarchism/package.nix
+++ b/pkgs/by-name/an/anarchism/package.nix
@@ -19,9 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace debian/anarchism.desktop \
-      --replace "/usr/bin/xdg-open" "${xdg-utils}/bin/xdg-open"
+      --replace-fail "/usr/bin/xdg-open" "${xdg-utils}/bin/xdg-open"
     substituteInPlace debian/anarchism.desktop \
-      --replace "file:///usr" "file://$out"
+      --replace-fail "file:///usr" "file://$out"
   '';
 
   installPhase = ''
