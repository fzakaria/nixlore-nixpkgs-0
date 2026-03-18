From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpu-screen-recorder-gtk: cannot record, `kms server died or never started`
Date: Wed, 18 Mar 2026 17:58:01 +0000
Message-ID: <500936.c4084528893@nixpkgs.nixlore.dev>
In-Reply-To: <500936@nixpkgs.nixlore.dev>
References: <500936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500936#issuecomment-4084528893
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `environment.shells` is conventionally managed by a `programs.<shell>.enable` option[^1].
And the description of `users.users.<name>.shell`[^2] actually tells you that:
> Don’t forget to enable your shell in `programs` if necessary, like `programs.zsh.enable = true;`

It would probably be nicer if nixos automatically added shells from the users config, but you can fix `pkexec` on your system by adding nushell to `environment.shells`.

[^1]: https://github.com/NixOS/nixpkgs/blob/5db1ac51c404fa61bd579108a3ffa4d56628fa15/nixos/modules/programs/zsh/zsh.nix#L318-L321
[^2]: https://github.com/NixOS/nixpkgs/blob/cda48547b432e8d3b18b4180ba07473762ec8558/nixos/modules/config/users-groups.nix#L268-L274
