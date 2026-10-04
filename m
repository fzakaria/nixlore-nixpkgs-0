From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dump1090-fa: fix build
Date: Sun, 04 Oct 2026 08:23:49 +0000
Message-ID: <570092.patch.f7eca6ea489f@nixpkgs.nixlore.dev>
In-Reply-To: <570092@nixpkgs.nixlore.dev>
References: <570092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570092/commits/f7eca6ea489fca89e4e9ae479973926b52a67e5e
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dump1090-fa/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/du/dump1090-fa/package.nix b/pkgs/by-name/du/dump1090-fa/package.nix
index df8cb12bec52..6d6fd40a243e 100644
--- a/pkgs/by-name/du/dump1090-fa/package.nix
+++ b/pkgs/by-name/du/dump1090-fa/package.nix
@@ -43,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
     "faup1090"
   ];
 
+  # interactive.c: error: '%5d' directive output may be truncated writing between 5 and 11 bytes into a region of size 7
+  # Upstreamed as https://github.com/flightaware/dump1090/pull/321
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=format-truncation";
+
   doCheck = true;
 
   installPhase = ''
