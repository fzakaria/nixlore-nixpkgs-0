From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pandoralauncher: init at 2.7.3
Date: Sun, 15 Feb 2026 14:47:39 +0000
Message-ID: <479811.c3904591791@nixpkgs.nixlore.dev>
In-Reply-To: <479811@nixpkgs.nixlore.dev>
References: <479811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479811#issuecomment-3904591791
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I happen to have also been testing out pandora-launcher in nix, and there might be some improvements you could take from it: https://github.com/dtomvan/nur-packages/blob/master/pkgs/pandora-launcher/package.nix

- `addDriverRunpath` for Nvidia support
- `OPENSSL_NO_VENDOR=1`
- Maybe it's a good idea to write a desktop file ourselves because the flatpak one upstream might not be intended for unsandboxed builds or other distros
- On my system, if `lspci` wasn't available to minecraft, it would crash (probably also an Nvidia thing)
- Conditionally pulling in dependencies. You set `meta.platforms = lib.platforms.linux`, but gpui apps should work on macos if you add the SDK from Apple and [set a `--feature` (see: zed package)](https://github.com/NixOS/nixpkgs/blob/a82ccc39b39b621151d6732718e3e250109076fa/pkgs/by-name/ze/zed-editor/package.nix#L193-L195) (NB I haven't actually tested the darwin build myself since I don't own a recent Mac, so that would require further investigation on whether it actually works)

Also, not in my package, but I'd like to see it anyways: `passthru.updateScript = nix-update-script {};`, so r-ryantm can update the package for us automatically when an update comes out.
