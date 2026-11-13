From: "Santiago Fraire Willemoes" <santiwilly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: fix build with system aws-lc
Date: Fri, 13 Nov 2026 09:23:34 +0000
Message-ID: <587573.patch.70f31f073d8a@nixpkgs.nixlore.dev>
In-Reply-To: <587573@nixpkgs.nixlore.dev>
References: <587573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587573/commits/70f31f073d8a4c881d2738bf7555c1d40d201154
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mistral-vibe/vibe-rs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
index 694ed3934bf7..2528d6e7d7f9 100644
--- a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
+++ b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   pkg-config,
   alsa-lib,
+  aws-lc,
   oniguruma,
   cacert,
   coreutils,
@@ -31,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     oniguruma
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
