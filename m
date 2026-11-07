From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lksctp-tools: enable strictDeps
Date: Sat, 07 Nov 2026 23:50:22 +0000
Message-ID: <584746.patch.8871b51b5d30@nixpkgs.nixlore.dev>
In-Reply-To: <584746@nixpkgs.nixlore.dev>
References: <584746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584746/commits/8871b51b5d30945cdb80282490ffa07a390d8281
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lk/lksctp-tools/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/lk/lksctp-tools/package.nix b/pkgs/by-name/lk/lksctp-tools/package.nix
index a0cccfb978c1..cb7abe6e226b 100644
--- a/pkgs/by-name/lk/lksctp-tools/package.nix
+++ b/pkgs/by-name/lk/lksctp-tools/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,6 +19,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  buildInputs = [ bashNonInteractive ];
+
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   meta = {
