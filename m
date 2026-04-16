From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "signal-desktop: deprecate commandLineArgs override"
Date: Thu, 16 Apr 2026 19:39:45 +0000
Message-ID: <510420.c4262902081@nixpkgs.nixlore.dev>
In-Reply-To: <510420@nixpkgs.nixlore.dev>
References: <510420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510420#issuecomment-4262902081
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on your definition of breaking. I consider my configuration broken unless it evaluates without warnings. It certainly at least suggests that my configuration will break at some point in the future unless I do something, but it is not clear *what* exactly I should do.

To clarify, an alias would not be enough (I sometimes start Signal using the desktop entry), and a desktop entry would not be enough (I sometimes start Signal without using the desktop entry). One should really wrap the executable itself, and like you said this would be better done in a separate derivation to avoid unnecessary rebuilds. The problem is that there isn't really a standard way to modify just one file in a derivation while keeping everything else intact (other files and derivation attributes). Some options are collected [here](https://nixos.wiki/wiki/Nix_Cookbook#Wrapping_packages) but they destroy things like `meta` and `passthru`. One could perhaps manually inherit a predefined list of attributes from the old derivation. If a robust enough solution emerges it could perhaps be added as a [trivial builder](https://nixos.org/manual/nixpkgs/unstable/#chap-trivial-builders), and then `commandLineArgs` could either be reimplemented using that or deprecated with a warning mentioning that. This is just one possibility.

In my case, I am using `commandLineArgs` to set `--force-device-scale-factor`, so it would make even more sense if there was a way to do that system-wide, but see https://github.com/electron/electron/issues/47289. Others might have different use cases.
