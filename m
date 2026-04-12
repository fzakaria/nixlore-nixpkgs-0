From: "Bartosz Stebel" <bartoszstebel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icu: patch pkgconfig paths too
Date: Sun, 12 Apr 2026 19:20:32 +0000
Message-ID: <509344.patch.8e74441e0cc2@nixpkgs.nixlore.dev>
In-Reply-To: <509344@nixpkgs.nixlore.dev>
References: <509344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509344/commits/8e74441e0cc240889613d68ad3fefcd5a1a7337e
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/icu/make-icu.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/icu/make-icu.nix b/pkgs/development/libraries/icu/make-icu.nix
index 00ba528081ac..e97f986af205 100644
--- a/pkgs/development/libraries/icu/make-icu.nix
+++ b/pkgs/development/libraries/icu/make-icu.nix
@@ -143,6 +143,7 @@ let
 
           substituteInPlace "$dev/bin/icu-config" \
             ${lib.concatMapStringsSep " " (r: "--replace '${r.from}' '${r.to}'") replacements}
+          substituteInPlace "$out/lib/pkgconfig/icu-uc.pc" --replace-fail "$out/lib" "$dev/lib"
         ''
       );
 
