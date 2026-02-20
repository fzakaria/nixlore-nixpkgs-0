From: "Adam Colwell" <adam@colwell.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] larksuite: add xdg-utils to PATH for external links
Date: Fri, 20 Feb 2026 06:28:41 +0000
Message-ID: <492376.patch.45bc5bc73532@nixpkgs.nixlore.dev>
In-Reply-To: <492376@nixpkgs.nixlore.dev>
References: <492376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492376/commits/45bc5bc73532916f2b6944505941e2b99f46191f
X-GitHub-Login: adamcolwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/larksuite/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/larksuite/package.nix b/pkgs/by-name/la/larksuite/package.nix
index 56f0e10fecf1..d3f17d03cf77 100644
--- a/pkgs/by-name/la/larksuite/package.nix
+++ b/pkgs/by-name/la/larksuite/package.nix
@@ -187,6 +187,7 @@ stdenv.mkDerivation {
         --set ELECTRON_DISABLE_SANDBOX 1 \
         --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
         --prefix LD_LIBRARY_PATH : ${rpath}:$out/opt/bytedance/lark:${addDriverRunpath.driverLink}/share \
+        --prefix PATH : ${lib.makeBinPath [ xdg-utils ]} \
         ${lib.optionalString (
           commandLineArgs != ""
         ) "--add-flags ${lib.escapeShellArg commandLineArgs}"}
