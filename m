From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mela: modernize
Date: Mon, 21 Sep 2026 03:39:02 +0000
Message-ID: <565403.patch.40e1c8f4490c@nixpkgs.nixlore.dev>
In-Reply-To: <565403@nixpkgs.nixlore.dev>
References: <565403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565403/commits/40e1c8f4490c2ba141ffef119884d59b4844e0a1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/me/mela/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mela/package.nix b/pkgs/by-name/me/mela/package.nix
index c5a9dc9f7ee5..52daf740ff5f 100644
--- a/pkgs/by-name/me/mela/package.nix
+++ b/pkgs/by-name/me/mela/package.nix
@@ -9,11 +9,14 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "mela";
   version = "2.0.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "vbertone";
     repo = "MELA";
-    rev = finalAttrs.version;
-    sha256 = "01sgd4mwx4n58x95brphp4dskqkkx8434bvsr38r5drg9na5nc9y";
+    tag = finalAttrs.version;
+    hash = "sha256-PjFblE0vt5LRyHovMgjqc+KpG7nw5lVSR8WSzitpTwc=";
   };
 
   nativeBuildInputs = [ gfortran ];
