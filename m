From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: remove unused installerIso module
Date: Sun, 11 Oct 2026 15:38:21 +0000
Message-ID: <572834.r5483876691@nixpkgs.nixlore.dev>
In-Reply-To: <572834@nixpkgs.nixlore.dev>
References: <572834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572834#pullrequestreview-5483876691
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice catch, I don't think this is used anywhere. It even looks like the line in `gnome/default.nix` has always been commented out. As you pointed out, the paths in `installer.nix` are also off, so this wouldn't even build out of the box.

A GNOME installation ISO can already be built quite easily using

```
nix-build -A config.system.build.isoImage -I nixos-config=nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix nixos/default.nix
```

so I don't think we need to keep this dead code around.

Verified that the release checks still pass after this change.

Thanks Léana :)

Reviewed-by: thunze <thunze@users.noreply.github.com>
