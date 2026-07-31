From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport staging-26.05] wrapGAppsHook: only wrap out/$outputBin by default
Date: Fri, 31 Jul 2026 02:31:30 +0000
Message-ID: <547586.c5138576220@nixpkgs.nixlore.dev>
In-Reply-To: <547586@nixpkgs.nixlore.dev>
References: <547586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547586#issuecomment-5138576220
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested as follows:

```
nix-build --no-out-link -A wrapGAppsHook3.tests
nix-build --no-out-link -A sysprof
nix-build --no-out-link -A mate-panel-with-applets
nix-build --no-out-link -A firefox
```

For the latter two, confirmed binaries are wrapped and include expected variables. (For firefox, with c5dca9b42a170875d7c02ffda4e8dea1faafa4ca reverted.)

And also confirmed that `debug` + `out` doesn't result in unwrapped binary with:

```
nix-build --no-out-link -E '
  with import ./. { system = "x86_64-linux"; };
  xemu.overrideAttrs (_: {
    __structuredAttrs = true;
  })
'
```
