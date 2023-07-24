From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Mon, 24 Jul 2023 10:24:15 +0000
Message-ID: <238557.c1647637745@nixpkgs.nixlore.dev>
In-Reply-To: <238557@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#issuecomment-1647637745
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Ok, so maybe a different approach that would also avoid rebuilding things that depend on the system path is to have one `json` file per revision instead of a global one. That file will still have to rebuilt, but only that.
> >
> >
> > But the issue is that you need to find it, so then we'd be back at having a changing reference to the JSON file in the `nixos-version` script, and we'd be rebuilding the system path and all its dependents on every version bump again, right?
> > The idea here is to make it possible for `nixos-version` to find the JSON file without needing to rebuild the script itself, but that means that we are less fine-grained. Unless we can do something with `$0` instead, as suggested above.
>
> Yes, I was thinking of using `$0` to find the associated `json` file

I see three scenarios to consider:
1. Calling `/run/current-system/sw/bin/nixos-version`
1. Calling `/nix/var/nix/profiles/system-$n-link/sw/bin/nixos-version`
1. Calling `/nix/store/xxxxx-nixos-version/bin/nixos-version`
1. Calling `nixos-version` through some unknown custom symlink

We could do something like
```
profileDir = "$(dirname $(dirname $(dirname $0)))"
versionInfo = "${profileDir}/nixos-version.json"

if [ ! -f "${versionInfo}" ]; then
  echo "..."
  exit 1
fi

<rest of the script>
```
Which would work for the first three. In the third case we throw an error, I don't think we have another option there.

The fourth one will depend on the structure of the symlink, but I think it's ok not to support this.

Do you see any other scenarios to consider?
