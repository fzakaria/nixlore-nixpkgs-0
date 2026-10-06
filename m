From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dosbox-staging: 0.82.2 -> 0.83.1
Date: Tue, 06 Oct 2026 22:34:27 +0000
Message-ID: <567324.r5435282708@nixpkgs.nixlore.dev>
In-Reply-To: <567324@nixpkgs.nixlore.dev>
References: <567324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567324#pullrequestreview-5435282708
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for updating this. I haven't been following upstream closely lately, but I'd imagine there'll be a hotfix release sometime. That said, we probably should update and modernize the package at the same time.

- The big issue is Nuked SC55 ROMs aren't being detected. It looks like this plugin needs to be packaged as well: https://github.com/johnnovak/Nuked-SC55-CLAP. Then we could use a switch like `withNukedSc55` to insert it into staging's closure.
- Probable Slirp fix in postPatch. Have not tested it yet.

``` nix
    substituteInPlace src/network/ethernet_slirp.cpp \
      --replace-fail '"libslirp.so.0"' '"${lib.getLib libslirp}/lib/libslirp.so.0"'
```
- I feel like we can automate the shortRev with an update script. 
- Not sure on the Darwin failure. @iedame?
- Should move to __structuredAttrs/strictDeps/versionCheckHook, etc.
