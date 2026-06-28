From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-ge-bin: package is not self-contained, breaking non-Steam usage
Date: Sun, 28 Jun 2026 19:31:58 +0000
Message-ID: <536380.c4827162558@nixpkgs.nixlore.dev>
In-Reply-To: <536380@nixpkgs.nixlore.dev>
References: <536380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536380#issuecomment-4827162558
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively, if the package is intentionally designed only for Steam usage, the package description should clearly state this limitation and recommend `wineWowPackages.full` or manual Proton installation for standalone usage.

The current description is quite explicit about this already:
```
Compatibility tool for Steam Play based on Wine and additional components. (This is intended for use in the `programs.steam.extraCompatPackages` option only.)
```

> The package name suggests it's a binary distribution of GE-Proton, but the actual contents are just symlinks to the source repository. This is misleading for users who expect a drop-in replacement for the upstream tarball.

I'm not sure what you are trying to say here. This *is* a binary distribution of GE-Proton, hence the use of the `-bin` suffix. It is not built from source and instead is just the release version taken straight from GE's repo.

>Workaround: Users can download the GE-Proton release manually from https://github.com/GloriousEggroll/proton-ge-custom/releases and extract it to ~/.local/share/Steam/compatibilitytools.d/ or use it directly with umu-launcher. This works correctly but defeats the purpose of having the package in nixpkgs.

I never used `umu-launcher` (at least not manually), and so I'm not familiar about how it works. But, simply using `hjem` or `home-manager` to link `pkgs.proton-ge-bin.steamcompattool` to the desired path (such as `~/.local/share/Steam/compatibilitytools.d/` in your case) should be enough.
