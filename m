From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opentabletdriver: disable update notification for the GUI
Date: Sun, 26 Apr 2026 10:38:43 +0000
Message-ID: <513664.patch.9742f6aa07c7@nixpkgs.nixlore.dev>
In-Reply-To: <513664@nixpkgs.nixlore.dev>
References: <513664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513664/commits/9742f6aa07c72c5b9aacddb4ea8d09fcaad187f5
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentabletdriver/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opentabletdriver/package.nix b/pkgs/by-name/op/opentabletdriver/package.nix
index b7a13d765b9b..1bc4e1f7b0b2 100644
--- a/pkgs/by-name/op/opentabletdriver/package.nix
+++ b/pkgs/by-name/op/opentabletdriver/package.nix
@@ -106,7 +106,8 @@ buildDotnetModule (finalAttrs: {
     ./generate-rules.sh > $out/lib/udev/rules.d/70-opentabletdriver.rules
 
     wrapProgram $out/bin/otd-gui \
-      "''${gappsWrapperArgs[@]}"
+      "''${gappsWrapperArgs[@]}" \
+      --add-flags --skipupdate
   '';
 
   desktopItems = [
