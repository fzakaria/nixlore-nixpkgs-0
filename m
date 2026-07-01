From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: antigravity-fhs: crash/coredump on exit
Date: Wed, 01 Jul 2026 21:19:07 +0000
Message-ID: <508746.c4860125972@nixpkgs.nixlore.dev>
In-Reply-To: <508746@nixpkgs.nixlore.dev>
References: <508746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508746#issuecomment-4860125972
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone runs into this issue: indeed, it is caused by the outdated `@parcel/watcher` that ships with `antigravity-ide`. I don't understand how such a widespread issue has remained unfixed for so long, given that the coredump spam can be reproduced on other Linux distributions as well.
As a workaround, I replaced `@parcel/watcher` with a newer version:
```
parcelWatcherFix = fetchurl {
    url = "https://registry.npmjs.org/@parcel/watcher-linux-x64-glibc/-/watcher-linux-x64-glibc-2.5.6.tgz";
    sha256 = "0bm4av1wd3yp0sim6pg0qkn8hibvh0z52yfgf8hx6cvvdksx5vj3";
  };
# ... overrideAttrs overlay:
postInstall = (oldAttrs.postInstall or "") + ''
  watcherPath="$out/lib/antigravity-ide/resources/app/node_modules/@parcel/watcher/build/Release/watcher.node"
  if [ -f "$watcherPath" ]; then
    tar xzf ${parcelWatcherFix} --strip-components=1 -C "$TMPDIR" package/watcher.node
    cp "$TMPDIR/watcher.node" "$watcherPath"
  fi
'';
```
