From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrsc-launcher: init at 5.29.0
Date: Mon, 10 Nov 2025 12:56:17 +0000
Message-ID: <460098.c3511477947@nixpkgs.nixlore.dev>
In-Reply-To: <460098@nixpkgs.nixlore.dev>
References: <460098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460098#issuecomment-3511477947
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I'm getting this now:

```
┌───────────────────>
│keenan in .cache/nixpkgs-review/pr-460098-2 via ❄️  impure (review-shell)
❄️ bsh ›
└─>openrsc
Unrecognized option: --prefix
Error: Could not create the Java Virtual Machine.
Error: A fatal exception has occurred. Program will exit.
```

I think we should take some inspiration from the [flatpak](https://github.com/flathub/vet.rsc.OpenRSC.Launcher/blob/master/vet.rsc.OpenRSC.Launcher.json):

- They're using openjdk17. Should work with jdk8, but just noting the flatpak difference.
- Their exec command is: `java -jar /app/share/OpenRSC.jar --dir ~/.var/app/vet.rsc.OpenRSC.Launcher/ --no-update`. We should also use `--no-update` flag and probably adjust the `--dir` accordingly (`~/.local/share/openrsc`) (again, probably not very nix, and I'm not sure that would work.)
- Should probably just outright [copy their desktop file](https://github.com/flathub/vet.rsc.OpenRSC.Launcher/blob/master/vet.rsc.OpenRSC.Launcher.desktop) and fix accordingly.

Unrelated: I haven't played Runescape since 2004, because I disliked the graphics of Runescape 2 (now called Old School Runescape). My Runescape (now called Runescape Classic) is the real Runescape!!
