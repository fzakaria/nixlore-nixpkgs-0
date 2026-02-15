From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb*: move CXXFLAGS into env for structuredAttrs
Date: Sun, 15 Feb 2026 18:45:42 +0000
Message-ID: <490780.patch.d4e30fa3a28b@nixpkgs.nixlore.dev>
In-Reply-To: <490780@nixpkgs.nixlore.dev>
References: <490780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490780/commits/d4e30fa3a28bb0a515d6bf3adac890a5ee306547
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 294876c28d17..ecb8349406a8 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -365,7 +365,9 @@ let
             rm -r "$out"/OFF
           '';
 
-        CXXFLAGS = lib.optionalString stdenv.hostPlatform.isi686 "-fpermissive";
+        env = lib.optionalAttrs stdenv.hostPlatform.isi686 {
+          CXXFLAGS = "-fpermissive";
+        };
 
         passthru = {
           inherit client;
