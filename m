From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: override.config.php still garbage collected
Date: Sat, 24 Jan 2026 10:51:46 +0000
Message-ID: <471903.c3794457672@nixpkgs.nixlore.dev>
In-Reply-To: <471903@nixpkgs.nixlore.dev>
References: <471903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471903#issuecomment-3794457672
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... is it possible that impermanence does its bind-mount thing _after_ systemd-tmpfiles runs?

Then you'd have:

* systemd-tmpfiles creates the correct symlink. Since it's in the tmpfiles config, it's part of your Nix config closure and thus not GCed
* The bind-mount from the persistence directory is created _over_ the newly created symlink. This contains the symlink from the previous boot (which is different if you run e.g. `nixos-rebuild boot`).
* This symlink is not part of your system configuration and thus deleted on the next GC.

Does that sound like an explanation for your case? It's kinda based on you updating via `boot`, otherwise you'd have the new config file symlinked in your bind-mount.

If that's the case then

* not activating at boot-time is a possible workaround.
* I'd like to warmly recommend https://github.com/nix-community/preservation which doesn't have this flaw since it doesn't use activation scripts, but mount units. That way, you can order the mount unit for your nextcloud data-dir to be mounted _before_ the tmpfiles setup.
    * I'd close this since it'd be a limitation of impermanence rather than a NixOS bug.
