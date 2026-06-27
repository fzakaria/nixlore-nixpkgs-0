From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blesh: No keyboard input after latest updates
Date: Sat, 27 Jun 2026 03:14:54 +0000
Message-ID: <535733.c4814979408@nixpkgs.nixlore.dev>
In-Reply-To: <535733@nixpkgs.nixlore.dev>
References: <535733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535733#issuecomment-4814979408
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the root cause.

In a Linux sandboxed build, `mwg_pp.awk` runs `./make_command.sh hash ...`, but `make_command.sh` has `#!/usr/bin/env bash`. Since `/usr/bin/env` is not available in the Nix Linux sandbox, the command fails with:
```text
sh: ./make_command.sh: not found
```
`mwg_pp.awk` currently does not check the exit status of the command expansion, so the hash expansion becomes empty and the generated output contains `local hash=''`.

I confirmed this locally by forcing a rebuild with `--option sandbox true`; it reproduces the same empty hashes and the same `sh: ./make_command.sh: not found` messages.

On the Nixpkgs side, the fix should be to patch the build-time shebang:
```nix
postPatch = ''
  patchShebangs --build make_command.sh
'';
```
I also confirmed this fix under `--option sandbox true`: after adding `patchShebangs --build make_command.sh`, the generated `decode.cmap` and `decode.bind` hashes are non-empty, `local hash=''` no longer appears, and keyboard input works after `ble-attach`.

@akinomyoga For upstream, I think it would be safer to fail the build when command expansion fails. A minimal change would be:
```diff
diff --git a/make/mwg_pp.awk b/make/mwg_pp.awk
index cfce5715..571d0d1b 100755
--- a/make/mwg_pp.awk
+++ b/make/mwg_pp.awk
@@ -1397,7 +1397,7 @@ function data_define(pair, _sep, _i, _k, _v, _capt, _rex) {
 function data_print(key) {
   add_line(d_data[key]);
 }
-function execute(command, _line, _caps, _n, _cfile) {
+function execute(command, _line, _caps, _n, _cfile, _status) {
   if (match(command, /^(>>?)[[:blank:]]*([^[:blank:]]*)/, _caps) > 0) {
     # 出力先の変更
     fflush(m_outpath);
@@ -1408,9 +1408,10 @@ function execute(command, _line, _caps, _n, _cfile) {
     }
   } else {
     _n = 0;
-    while ((command | getline _line) > 0)
+    while ((_status = (command | getline _line)) > 0)
       _lines[_n++] = _line;
-    close(command);
+    if (_status < 0 || close(command) != 0)
+      print_error("mwgpp:#%$", "command failed: " command);
 
     _cfile = "$(" command ")";
     gsub(/[\\"]/, "\\\\&", _cfile);
```
I can also open an upstream PR for this guard, together with the `skip-readonly-runtime-dir.patch` change if useful. However, both changes are already available as patch files, so I am also fine with you applying/adapting them directly on your side.

If you take them directly, I would appreciate being added as a co-author:
```text
Co-authored-by: Katsumi Takeuchi <contact@hibi.day>
```
