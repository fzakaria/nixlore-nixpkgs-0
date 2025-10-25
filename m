From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] firefox: make GTK_PATH condition more explicit
Date: Sat, 25 Oct 2025 01:42:22 +0000
Message-ID: <455419.patch.0c07149dd047@nixpkgs.nixlore.dev>
In-Reply-To: <455419@nixpkgs.nixlore.dev>
References: <455419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455419/commits/0c07149dd0470e6928a33b3fc183175d563da15d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"If list is not empty, set GTK_PATH; otherwise don't" is more obvious
than "If it's Darwin, then assume GTK is not used" (requires some
knowledge about toolkits).
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index dd44ba294bd5..6811f9214fae 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -312,7 +312,7 @@ let
         "MOZ_ALLOW_DOWNGRADE"
         "1"
       ]
-      ++ lib.optionals (!isDarwin) [
+      ++ lib.optionals (gtk_modules != [ ]) [
         "--suffix"
         "GTK_PATH"
         ":"
