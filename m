From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] svp: use correct mpv wrapper
Date: Sat, 27 Dec 2025 17:11:17 +0000
Message-ID: <474601.patch.95d5b2dfa310@nixpkgs.nixlore.dev>
In-Reply-To: <474601@nixpkgs.nixlore.dev>
References: <474601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474601/commits/95d5b2dfa310d248a1161066ad0ca85aa00a4e11
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svp/mpv.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sv/svp/mpv.nix b/pkgs/by-name/sv/svp/mpv.nix
index 8c4e7839c1ca..daf2f61b637c 100644
--- a/pkgs/by-name/sv/svp/mpv.nix
+++ b/pkgs/by-name/sv/svp/mpv.nix
@@ -1,11 +1,12 @@
 {
   lib,
+  mpv,
   mpv-unwrapped,
   ocl-icd,
 }:
 
-mpv-unwrapped.wrapper {
-  mpv = mpv-unwrapped.override { vapoursynthSupport = true; };
+mpv.override {
+  mpv-unwrapped = mpv-unwrapped.override { vapoursynthSupport = true; };
   extraMakeWrapperArgs = [
     # Add paths to required libraries
     "--prefix"
