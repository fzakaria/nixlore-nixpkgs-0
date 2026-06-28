From: "Brensom" <Brensom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-ge-bin: package is not self-contained, breaking non-Steam usage
Date: Sun, 28 Jun 2026 20:08:13 +0000
Message-ID: <536380.c4827252702@nixpkgs.nixlore.dev>
In-Reply-To: <536380@nixpkgs.nixlore.dev>
References: <536380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536380#issuecomment-4827252702
X-GitHub-Login: Brensom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gliczy You're absolutely right, and I apologize for the noise. After posting this on Reddit and getting feedback from the community, I realize the issue was entirely with my approach, not the package itself.

The problem was that I was trying to use `proton-ge-bin` imperatively (like on Arch) instead of declaratively (the NixOS way). Specifically:

1. I was launching games via `nix-shell -p umu-launcher`, which sets a custom TMPDIR that breaks pressure-vessel's /tmp isolation
2. I was trying to run `proton run` directly, which requires FHS that NixOS doesn't provide
3. I wasn't using the proper NixOS integration paths

The community pointed me to working solutions:

**Solution 1: Faugus Launcher** (https://github.com/Faugus/faugus-launcher)
- Available in nixpkgs as `faugus-launcher`
- Uses UMU-Launcher under the hood with proper NixOS integration
- Has built-in Proton Manager for GE-Proton, CachyOS-Proton, etc.
- Multiple users confirmed it works perfectly on NixOS 26.05

**Solution 2: Heroic Games Launcher**
- Available in nixpkgs, wrapped in FHS environment
- Has native UMU integration
- Works out-of-the-box for non-Steam games

**Solution 3: Steam + legendary-gl integration** (from u/kesor)
```nix
# home-manager
programs.steam.extraCompatPackages = [ pkgs.legendary-gl pkgs.proton-ge-bin ];
```
Then add non-Steam game in Steam, and in the command field use `proton` or `legendary`. For legendary, specify proton in `~/.config/legendary/config.ini` under `[default] wrapper = ...`

**Solution 4: Proper umu-launcher installation**
Instead of `nix-shell -p umu-launcher`, install it via `environment.systemPackages` and use it with manually downloaded GE-Proton (not from nixpkgs).

The package `proton-ge-bin` is correctly designed for `programs.steam.extraCompatPackages` as documented. My mistake was trying to use it outside that context without understanding the NixOS-specific integration requirements.

I'll close this issue. Thanks for your patience and for maintaining the package.
