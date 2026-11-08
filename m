From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anki-mac-helper: fix build and add update script
Date: Sun, 08 Nov 2026 14:29:42 +0000
Message-ID: <584031.c6722726204@nixpkgs.nixlore.dev>
In-Reply-To: <584031@nixpkgs.nixlore.dev>
References: <584031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584031#issuecomment-6722726204
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If an anki update doesn't test that it builds on darwin, there's numerous other ways the build can break too, right? Like, this fixes one low-hanging-fruit, but at the end of the day, either the build is tested on darwin, and this sorta stuff is caught, or it isn't.

I think the sorta ideal way to keep these versions correct would be to have an updateScript for anki which parses out the pyproject version and checks it's still up-to-date over here too, since that matches how I think most version numbers in nixpkgs get updated, and that would reduce the chance of it getting out of sync.

... I do also have one kinda silly idea for how we could force anki updates to update this version, we could do something like:

```
preCheck = ''
  macHelperVersion=$(grep -Po '^version = "\K[^"]+' "$src/qt/mac/pyproject.toml
  if [[ "$macHelperVersion" != "${anki-mac-helper.version}" ]]; then echo "anki-mac-helper version mismatch"; exit 1; fi
''
```

in anki's check phase, even on linux, and that'd make it fail hard for that specific issue, right?
