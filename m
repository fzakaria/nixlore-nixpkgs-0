From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Wed, 03 Jun 2026 20:59:55 +0000
Message-ID: <521962.c4616671921@nixpkgs.nixlore.dev>
In-Reply-To: <521962@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#issuecomment-4616671921
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it might be caused by `DOTNET_ROOT` in the wrapped program (why `osu!` works) but not there for the darwin app bundle

i was suspicious of the Info.plist because I see keys like `LSRequiresIPhoneOS` and some iphones related stuff, I though they might trigger some additional sandboxing to restrict input? Im not sure about this

also in the homebrew bundled osu:

```console
$ ls -la /Applications/osu!.app/Contents/Resources/
╭───┬────────────────────────────────────────────────────────┬──────┬────────┬─────╮
│ # │                          name                          │ type │ target │ ... │
├───┼────────────────────────────────────────────────────────┼──────┼────────┼─────┤
│ 0 │ /Applications/osu!.app/Contents/Resources/AppIcon.icns │ file │        │ ... │
│ 1 │ /Applications/osu!.app/Contents/Resources/Assets.car   │ file │        │ ... │
╰───┴────────────────────────────────────────────────────────┴──────┴────────┴─────╯
```

they have real icon files not AppIcon.png, maybe you can try using png2icns (super old in nixpkgs) to convert it?
