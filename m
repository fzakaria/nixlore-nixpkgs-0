From: "James Gallicchio" <jamesgallicchio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libressl: fix checkphase objdump error when cross compiling
Date: Sat, 12 Sep 2026 06:43:56 +0000
Message-ID: <562491.patch.09863d3af0d8@nixpkgs.nixlore.dev>
In-Reply-To: <562491@nixpkgs.nixlore.dev>
References: <562491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562491/commits/09863d3af0d87fedadbd1d86aa55b571aa226404
X-GitHub-Login: JamesGallicchio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libressl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index dd409c5bfe9f..1e654c76d2a1 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -70,7 +70,7 @@ let
         # missing a .note.GNU-stack section. An executable stack is dangerous
         # and unintentional, but without this check the derivation will build
         # and even run if W^X is not enforced; it would fail dangerously.
-        objdump -p **/*.so | awk '
+        $OBJDUMP -p **/*.so | awk '
           BEGIN { res = 0 }
           /file format/ { file = $1 }
           /STACK/ { stack = 1; next }
