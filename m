From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Fri, 26 Sep 2025 14:42:57 +0000
Message-ID: <434721.c3339017529@nixpkgs.nixlore.dev>
In-Reply-To: <434721@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#issuecomment-3339017529
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@themadbit 
Sorry for the delay, I finally got around to fixing the test failure I refered here (had the link wrong in my previous reply, but that also fixed the last 404 as well for me somehow)

> I've had a look at the test failure, and I'm not sure where it's supposed to be installed but test fails with 404 error on e.g. common/common-util.js and other files in cryptpad src dir
> 
> After adding symlinks from ../../src/common/* to www/common (including files in subdirectories) then at least the selenium test passes, I didn't check further (yet)

I checked the cryptpad official container and they don't have such links, but instead it looks like cryptpad serves the `./src` directory, so adding it as follow seems to work:
```diff
@@ -181,7 +188,7 @@ buildNpmPackage {
     makeWrapper "${lib.getExe nodejs}" "$out/bin/cryptpad" \
       --add-flags "$out_cryptpad/server.js" \
       --run "mkdir -p \$HOME/.local/share/cryptpad && cd \$HOME/.local/share/cryptpad" \
-      --run "for d in customize.dist lib www scripts; do ${coreutils}/bin/ln -sf \"$out_cryptpad/\$d\" .; done" \
+      --run "for d in src customize.dist lib www scripts; do ${coreutils}/bin/ln -sf \"$out_cryptpad/\$d\" .; done" \
       --run "if ! [ -d customize ]; then \"${lib.getExe nodejs}\" \"$out_cryptpad/scripts/build.js\"; fi"
   '';
 ```

While I was here I also simplified the components dir with symlinks to save a bit of space:
```diff
@@ -156,6 +156,13 @@ buildNpmPackage {
     # Move to install directory manually.
     npm run install:components
     mv www/components "$out_cryptpad/www/"
+    # optimization: replace copies with symlinks...
+    for d in "$out_cryptpad/www/components/"*; do
+      d="''${d##*/}"
+      [ -e "$out_cryptpad/node_modules/$d" ] || continue
+      rm -rf "$out_cryptpad/www/components/$d"
+      ln -Tfs "../../node_modules/$d" "$out_cryptpad/www/components/$d"
+    done
 
     # install OnlyOffice (install-onlyoffice.sh without network)
     mkdir -p "$out_cryptpad/www/common/onlyoffice/dist"
```

I can't push on your branch but you can find these two diffs here: https://github.com/martinetd/nixpkgs/commits/cryptpad/

with that, tests pass and I think we're good to go - it's missing the install_onlyoffice.sh check but I can't say I care enough at this point.
I'll try to find some time to test on a real server after you've picked the patch, but I'm fairly confident it's ok
