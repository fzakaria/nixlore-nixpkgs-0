From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome complains that its SUID sandbox isn't configured correctly
Date: Fri, 19 Mar 2021 01:43:45 +0000
Message-ID: <89599.c802451266@nixpkgs.nixlore.dev>
In-Reply-To: <89599@nixpkgs.nixlore.dev>
References: <89599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89599#issuecomment-802451266
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `security.wrappers` alone is not enough, because Google Chrome looks for its SUID sandbox helper program next to its other files in the store, at `/nix/store/…-google-chrome-…/share/google/chrome/chrome-sandbox`. I fixed this by using a package that mostly copies the standard Chrome package but replaces that `chrome-sandbox` file with a symbolic link to the SUID wrapper (in `/run/wrappers/bin`) for the standard Chrome package's `chrome-sandbox` file. The one disadvantage of this method I see is that, because it means keeping two slightly-different Chrome packages around, it wastes space if one doesn't optimise one's Nix store, though I keep auto-optimisation on.

I previously tried using an activation script to copy Chrome into `/etc` so that the `chrome-sandbox` file could have the required ownership and permission mode. That worked too, but of course Chrome has no business being in `/etc`.

Before that, I tried [this `LD_PRELOAD` hack](https://unix.stackexchange.com/a/317887) to redirect Chrome's attempts to access its sandbox helper in the store to the corresponding SUID wrapper, but that apparently made Chrome deadlock (`strace` showed a sea of futex wait timeouts).
