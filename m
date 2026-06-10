From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] termtekst: use --replace-fail
Date: Wed, 10 Jun 2026 14:33:17 +0000
Message-ID: <530386.patch.b7a6c8c76782@nixpkgs.nixlore.dev>
In-Reply-To: <530386@nixpkgs.nixlore.dev>
References: <530386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530386/commits/b7a6c8c7678260cd93ca5ec8283590e9b2ebabec
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termtekst/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/termtekst/package.nix b/pkgs/by-name/te/termtekst/package.nix
index 619971dbecca..bcb0e3dd8378 100644
--- a/pkgs/by-name/te/termtekst/package.nix
+++ b/pkgs/by-name/te/termtekst/package.nix
@@ -26,9 +26,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   patchPhase = ''
     substituteInPlace setup.py \
-      --replace "assert" "assert 1==1 #"
+      --replace-fail "assert" "assert 1==1 #"
     substituteInPlace src/tt \
-      --replace "locale.setlocale" "#locale.setlocale"
+      --replace-fail "locale.setlocale" "#locale.setlocale"
   '';
 
   meta = {
