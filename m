From: "ARitz-Cracker" <ARitz-Cracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: UI renders no text
Date: Thu, 30 Jul 2026 15:01:39 +0000
Message-ID: <546204.c5132527117@nixpkgs.nixlore.dev>
In-Reply-To: <546204@nixpkgs.nixlore.dev>
References: <546204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546204#issuecomment-5132527117
X-GitHub-Login: ARitz-Cracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@isti115 
> [@ARitz-Cracker](https://github.com/ARitz-Cracker) Please forgive my limited / surface level understanding of this, but shouldn't something like the following work as well in a `shell.nix` file?
> [...]

Looking at the function docs and its source, seems like all the `makeSearchPath` function does is
1. remove any `null` entries in the array
2. append `/`, plus the first arg (in your case `"share"`) with everything in the second arg
    - This transforms `[ pkgs.gsettings-desktop-schemas pkgs.gtk3 ]` to `[ "${pkgs.gsettings-desktop-schemas}/share" "${pkgs.gtk3}/share" ]`
3. join everything in the array with `":"`
    - Resulting in `"${pkgs.gsettings-desktop-schemas}/share:${pkgs.gtk3}/share"`

So your first example, you're effectively doing `XDG_DATA_DIRS = "${pkgs.gsettings-desktop-schemas}/share:${pkgs.gtk3}/share"` which clearly isn't the same thing.
