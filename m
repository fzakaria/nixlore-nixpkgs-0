From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-vpn: Split tunneling backend missing from package.
Date: Sat, 17 Oct 2026 21:13:51 +0000
Message-ID: <559185.c6241201435@nixpkgs.nixlore.dev>
In-Reply-To: <559185@nixpkgs.nixlore.dev>
References: <559185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559185#issuecomment-6241201435
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to disappoint you. I am maintaining the `proton-vpn` package on macOS without the ability to test packages on Linux. The other maintainers currently seem to have limited time as well. Remember that Nixpkgs is supported by volunteers during their free time, so reviews and merges can take a while-particularly for non-trivial updates.

This PR (https://github.com/NixOS/nixpkgs/pull/551532) would likely resolve your issues but has not yet been merged. It's currently waiting for https://github.com/NixOS/nixpkgs/pull/399775 to get available on master.

> Do we need to wait until 26.11? Switch to unstable versions?

That depends on your `nixpkgs` version your following. If you use stable (26.04, for example), we would need to backport the update after it gets merged. Otherwise, it will appear only in the next release (26.11), provided it merges before the merge window closes. If you prefer the latest changes, I suggest switching to unstable.

> If I knew how the whole process worked I would maintain it for myself since every Proton app in Nixpkgs

Nixpkgs needs active maintainers. It would be great if you could join by tracking releases of apps you use and submitting updates. Start by updating packages with the update script:
```console
nix-shell maintainers/scripts/update.nix --argstr package <package-name> --argstr commit true
```
This command generates the commit message automatically as well. Make sure to test the packages and then create a PR. If an update breaks a package, try to investigate or open a draft pull request and ask the community.
