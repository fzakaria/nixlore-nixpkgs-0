From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dwz: limit to elf platforms
Date: Fri, 26 Dec 2025 04:56:52 +0000
Message-ID: <474245.patch.255d1ef1afb8@nixpkgs.nixlore.dev>
In-Reply-To: <474245@nixpkgs.nixlore.dev>
References: <474245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474245/commits/255d1ef1afb8e96f59cbe283391c4c7398f5075c
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwz/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dw/dwz/package.nix b/pkgs/by-name/dw/dwz/package.nix
index ffc8391cea14..e660f627d204 100644
--- a/pkgs/by-name/dw/dwz/package.nix
+++ b/pkgs/by-name/dw/dwz/package.nix
@@ -45,6 +45,6 @@ stdenv.mkDerivation rec {
     mainProgram = "dwz";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ jbcrail ];
-    platforms = lib.platforms.linux;
+    platforms = [ lib.systems.inspect.patterns.isElf ];
   };
 }
