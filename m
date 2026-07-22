From: "hnefatl" <hnefatl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: crashes on startup
Date: Wed, 22 Jul 2026 18:52:26 +0000
Message-ID: <543013.c5050166591@nixpkgs.nixlore.dev>
In-Reply-To: <543013@nixpkgs.nixlore.dev>
References: <543013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543013#issuecomment-5050166591
X-GitHub-Login: hnefatl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edit: nvm, it crashes on the next start. Deleting the plugins has a similar effect, it seems like the network plugin is incompatible with the current version or something?

After a recent update, I also got
```sh
> orca-slicer
free(): invalid size
zsh: abort (core dumped)  orca-slicer
```

Deleting `~/.config/OrcaSlicer/OrcaSlicer.conf` allowed the program to start but wiped most of my settings. When started, it created a new `OrcaSlicer.conf` file (which it was able to start with), so the `free` appears to happen as a result of a setting in that file.

> [!CAUTION]
> Take a backup before modifying files.

I diffed the "new-working" vs "old-broken" file and changed individual settings until it started fine.

In my case, **changing `"installed_networking": true` to `"installed_networking": false` allowed my install to start and retained settings**. I then just needed to reinstall the networking plugin when prompted (after opening the "device" page with a networked printer selected). So looks like a migration issue related to the networking plugin.
