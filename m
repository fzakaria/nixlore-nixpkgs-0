From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] racket: fix wrapGApp calls
Date: Sun, 28 Sep 2025 14:46:33 +0000
Message-ID: <446925.patch.265d508336fb@nixpkgs.nixlore.dev>
In-Reply-To: <446925@nixpkgs.nixlore.dev>
References: <446925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446925/commits/265d508336fbab0ff8264481bf3542f7023d59a0
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/racket/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ra/racket/package.nix b/pkgs/by-name/ra/racket/package.nix
index 82be2c38d614..03ed6377f94d 100644
--- a/pkgs/by-name/ra/racket/package.nix
+++ b/pkgs/by-name/ra/racket/package.nix
@@ -87,8 +87,19 @@ minimal.overrideAttrs (
         export XDG_CACHE_HOME=$(mktemp -d)
       '';
 
+    dontWrapGApps = true;
+
     preFixup = lib.optionalString (!isDarwin) ''
       gappsWrapperArgs+=("--set" "LOCALE_ARCHIVE" "${glibcLocales}/lib/locale/locale-archive")
+
+      find $out/bin -type f -executable -print0 |
+          while IFS= read -r -d ''' f; do
+              if test "$(file --brief --mime-type "$f")" = application/x-executable; then
+                  wrapGApp "$f"
+              fi
+          done
+
+      wrapGApp $out/lib/racket/gracket
     '';
 
     passthru =
