From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] scribus: fix build with poppler 26.07.0
Date: Fri, 02 Oct 2026 17:59:06 +0000
Message-ID: <569531.patch.d9ad7e6b895b@nixpkgs.nixlore.dev>
In-Reply-To: <569531@nixpkgs.nixlore.dev>
References: <569531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569531/commits/d9ad7e6b895bad57601d1230cc3472ede258a6b3
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 57c499f656c725793a2f89ab429e02253f72a15c)
---
 pkgs/by-name/sc/scribus/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sc/scribus/package.nix b/pkgs/by-name/sc/scribus/package.nix
index d8a55eb8e7d3..92b68a7669a8 100644
--- a/pkgs/by-name/sc/scribus/package.nix
+++ b/pkgs/by-name/sc/scribus/package.nix
@@ -114,6 +114,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/scribusproject/scribus/commit/2b9405a00a96a09e0183190ddc9f83d44963d4e0.patch";
       hash = "sha256-4v+Ba+JODwNg4YLmwpFeBfIxk1j+RcZdtznPFeQ+H+w=";
     })
+    (fetchpatch {
+      name = "fix-build-with-poppler-26.07.0.patch";
+      url = "https://github.com/scribusproject/scribus/commit/ba246c3a2dd086b4e84517723beab159736ba9ba.patch";
+      hash = "sha256-nfJ3eKBhuWC4IO2+IbqNOz0UWTD4UOKtfZXz5ch6NVE=";
+    })
   ];
 
   postPatch = ''
