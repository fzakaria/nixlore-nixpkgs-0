From: "Julian Yap" <jyap808@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcv-rack: fetch pffft from VCV Rack's dependency mirror
Date: Wed, 09 Dec 2026 07:45:59 +0000
Message-ID: <599728.patch.697fb9480b47@nixpkgs.nixlore.dev>
In-Reply-To: <599728@nixpkgs.nixlore.dev>
References: <599728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599728/commits/697fb9480b4775f9a1b59c832479181f776250a7
X-GitHub-Login: jyap808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcv-rack/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vc/vcv-rack/package.nix b/pkgs/by-name/vc/vcv-rack/package.nix
index cdfd95a002b4..22f96bf4f4a5 100644
--- a/pkgs/by-name/vc/vcv-rack/package.nix
+++ b/pkgs/by-name/vc/vcv-rack/package.nix
@@ -7,6 +7,7 @@
   fetchFromBitbucket,
   fetchFromGitHub,
   fetchpatch,
+  fetchzip,
   ghc_filesystem,
   glew,
   glfw,
@@ -76,10 +77,8 @@ let
     rev = "2fc6405883f8451944ed080547d073c8f9f31898";
     hash = "sha256-/QZFZuI5kSsEvSfMJlcqB1HiZ9Vcf3vqLqWIMEgxQK8=";
   };
-  pffft-source = fetchFromBitbucket {
-    owner = "jpommier";
-    repo = "pffft";
-    rev = "74d7261be17cf659d5930d4830609406bd7553e3";
+  pffft-source = fetchzip {
+    url = "https://vcvrack.com/downloads/dep/pffft.zip";
     hash = "sha256-gYaumUeXYf3axAexGqWI/tYBs1dyebjAESo4o/DTjCA=";
   };
   simde-source = fetchFromGitHub {
