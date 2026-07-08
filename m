From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso: re-sign with stable identifier so macOS Accessibility persists across rebuilds
Date: Wed, 08 Jul 2026 00:03:37 +0000
Message-ID: <517790.c4910143334@nixpkgs.nixlore.dev>
In-Reply-To: <517790@nixpkgs.nixlore.dev>
References: <517790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517790#issuecomment-4910143334
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ codesign -dvv $(type -p espanso)
Executable=/nix/store/zwjjglivhnhrwl58gzndwl7prf5rkhjg-espanso-2.3.0/bin/espanso
Identifier=com.federicoterzi.espanso
Format=Mach-O thin (arm64)
CodeDirectory v=20400 size=131474 flags=0x2(adhoc) hashes=4103+2 location=embedded
Signature=adhoc
Info.plist=not bound
TeamIdentifier=not set
Sealed Resources=none
Internal requirements count=0 size=12
```
As far as I can tell this doesn't work as intended. My overlay seems to produce the intended codesign changes, but I am still re-prompted for accessibility permissions upon darwin-rebuild switch.

@sfriedenberg-etsy can you identify any issues? <https://github.com/n8henrie/nixpkgs/blob/568705761fc92e5b6f6de31ad59899182b1fc5e2/pkgs/by-name/es/espanso/package.nix>

Has this continued working for you?
