From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: only apply PIE by default when CGO is enabled
Date: Fri, 07 Nov 2025 09:24:03 +0000
Message-ID: <458867.c3501465930@nixpkgs.nixlore.dev>
In-Reply-To: <458867@nixpkgs.nixlore.dev>
References: <458867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458867#issuecomment-3501465930
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Go toolchain isn't only used within nixpkgs. This won't only affect those 200 packages that are in nixpkgs and set CGO_ENABLED = 0, but every downstream consumer of buildGoModule or the Go toolchain, for a fraction of that see https://github.com/search?q=%22CGO_ENABLED+%3D+0%22+lang%3Anix+&type=code

Yes I had that in mind, however not all the downstream consumers needs the ability to run the binaries without having the Nix store available so only a smaller subset of what we can see is impacted.

> Packages who do `unsafe` code and consider this a relevant security risk should probably enable `buildmode=pie` in Nixpkgs instead, so I wouldn't even vouch for making `builmode=pie` default behaviour, since it's -as shown here- breaking.

I'm not sure it should be opt-in. It is harder to spot the packages that might benefit from it than having downstream consumers disabling the flag if they need it for their use cases.

For references:
* [Fedora uses `buildmode=pie` by default](https://fedoraproject.org/wiki/Changes/golang-buildmode-pie)
* [ArchLinux have it in their default flags on the guideline page](https://wiki.archlinux.org/title/Go_package_guidelines)
* If I remember correctly Alpine and Gentoo do it too


That being said for the upcoming release this PR feels like a good middle ground. We can still discuss how we should handle the `CGO_ENABLED=0` package after the release. WDYT?
