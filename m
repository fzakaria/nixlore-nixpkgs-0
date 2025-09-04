From: "jasonxue" <jason@xuechunxi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbw: add optional nushell, powershell, elvish and fig completions
Date: Thu, 04 Sep 2025 11:30:54 +0000
Message-ID: <440124.patch.47113d9a44c8@nixpkgs.nixlore.dev>
In-Reply-To: <440124@nixpkgs.nixlore.dev>
References: <440124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440124/commits/47113d9a44c821435aee12e43617334eb650de5d
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbw/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
index 68ae87c74759..d26a393cab76 100644
--- a/pkgs/by-name/rb/rbw/package.nix
+++ b/pkgs/by-name/rb/rbw/package.nix
@@ -11,17 +11,14 @@
   withFzf ? false,
   fzf,
   perl,
-
   # rbw-rofi
   withRofi ? false,
   rofi,
   xclip,
-
   # pass-import
   withPass ? false,
   pass,
 }:
-
 rustPlatform.buildRustPackage rec {
   pname = "rbw";
   version = "1.14.1";
@@ -54,6 +51,21 @@ rustPlatform.buildRustPackage rec {
       --fish <($out/bin/rbw gen-completions fish) \
       --zsh <($out/bin/rbw gen-completions zsh)
   ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for shell in nushell powershell elvish fig; do
+      case "$shell" in
+        nushell)    dir=share/nushell/completions;    file=rbw.nu ;;
+        powershell) dir=share/powershell/completions; file=rbw.ps1 ;;
+        elvish)     dir=share/elvish/completions;     file=rbw.elv ;;
+        fig)        dir=share/fig/completions;        file=rbw.ts ;;
+      esac
+
+      echo "rbw: generating $shell completion..." >&2
+
+      install -d "$out/$dir"
+      echo "$($out/bin/rbw gen-completions "$shell" 2>/dev/null || true)" > "$out/$dir/$file"
+    done
+  ''
   + lib.optionalString withFzf ''
     install -Dm755 -t $out/bin bin/rbw-fzf
     substituteInPlace $out/bin/rbw-fzf \
