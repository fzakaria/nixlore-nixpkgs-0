From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rss-bridge-cli: throws `The FileCache path is not writable: lib/../cache/` on invocation
Date: Tue, 30 Jun 2026 21:14:17 +0000
Message-ID: <467012.c4847974131@nixpkgs.nixlore.dev>
In-Reply-To: <467012@nixpkgs.nixlore.dev>
References: <467012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467012#issuecomment-4847974131
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for reporting. I tracked the SQLite cache issue down to a bug upstream and fixed it there: https://github.com/RSS-Bridge/rss-bridge/pull/5022. Please update yourself if you really want to fix it soon-ish.

---

And the rss-bridge-cli issue is just caused by not providing a writable filecache path. A quick and dirty fix that should better use nixpkgs wrapper functions:
```patch
diff --git a/pkgs/by-name/rs/rss-bridge-cli/package.nix b/pkgs/by-name/rs/rss-bridge-cli/package.nix
index 51b1fc079646..dd02a4e5b466 100644
--- a/pkgs/by-name/rs/rss-bridge-cli/package.nix
+++ b/pkgs/by-name/rs/rss-bridge-cli/package.nix
@@ -24,6 +24,8 @@ let
   phpBin = "${phpWithExts}/bin/php";
 in
 (writeShellScriptBin "rss-bridge-cli" ''
+  export RSSBRIDGE_FILECACHE_PATH="''${XDG_CACHE_HOME:-$HOME/.cache}/rss-bridge/"
+  mkdir -p "$RSSBRIDGE_FILECACHE_PATH"
   ${phpBin} ${rss-bridge}/index.php "$@"
 '').overrideAttrs
   (oldAttrs: {
```
As @ymeister seems quite unresponsive, does one of you want to take over maintainership for rss-bridge-cli?
I'm rather pondering dropping it, as it has to be broken like that since over a year, and it's a downstream wrapper around rss-bridge. For me, this issue can be closed now.
