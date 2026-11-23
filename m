From: "Markus J. Ankenbrand" <markus.ankenbrand@uni-wuerzburg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcmtk: patch CVE-2026-133167
Date: Mon, 23 Nov 2026 08:51:24 +0000
Message-ID: <592023.patch.1c9551017c92@nixpkgs.nixlore.dev>
In-Reply-To: <592023@nixpkgs.nixlore.dev>
References: <592023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592023/commits/1c9551017c92960804e092dc3bf7a94ca78d13c2
X-GitHub-Login: iimog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport upstream commit f9fbc4f
Related to: #591287
---
 pkgs/by-name/dc/dcmtk/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/dc/dcmtk/package.nix b/pkgs/by-name/dc/dcmtk/package.nix
index a2ee1b9696e9..8863f2253183 100644
--- a/pkgs/by-name/dc/dcmtk/package.nix
+++ b/pkgs/by-name/dc/dcmtk/package.nix
@@ -25,6 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # Remove when updating past 3.7.1.
+    (fetchpatch {
+      name = "CVE-2026-133167.patch";
+      url = "https://github.com/DCMTK/dcmtk/commit/f9fbc4f3687a43e8342d85ef5584edf6f15f9fc9.patch";
+      hash = "sha256-8ZbcmUYjzbnFxlzKhhE11LeUmr46Mr/gkZdD9V4ocKg=";
+    })
     # Remove when updating past 3.7.0.
     (fetchpatch {
       name = "CVE-2026-5663.patch";
