From: "rafaelcga" <rafaelcga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 15 Apr 2026 17:20:11 +0000
Message-ID: <446307.c4254066341@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4254066341
X-GitHub-Login: rafaelcga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please post the error message which you are getting? It works on the machine of others (as well as the tests) and the file, although being in `/nix/store`, is readable for everyone.

My bad, it turned out to be an error due to the use of DynamicUser and its interaction with `sops-nix` when creating the credential file under the `crowdsec` user.

> I'm aware of this and if I recall correctly, I already mentioned that little "issue" above somewhere in the history. However, I've decided to use `environment.etc` for now to keep things simple for now. Your setup for example doesn't remove the removed notifications from the declaration which [this issue](https://github.com/NixOS/nixpkgs/issues/458206) reports. Of course, one way would be to _always_ remove all files and directories of the setup again and again which I don't know is a nicer solution, although it would fix the issue that, if the user specifies a different `config_dir` that everything else should work fine. However, I'm open to discuss that in a follow-up PR as this PR is already big and tested enough and I don't want to apply any big changes if possible, only necessary fixes to get this PR (hopefully) merged.

Yep, it makes sense not to delay this merge any further. However, this approach could be interesting for making sure the user defined directories are respected, instead of just setting up in `/etc` despite giving the option not to. Another way of solving this, similar to how you did with `environment.etc` could be creating all files and directories in a derivation with `pkgs.runCommand` and just executing a single `cp` on `crowdsec-setup`.
