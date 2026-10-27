From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/virtualisation/podman: `virtualisation.podman.defaultNetwork.settings` written to a path podman no longer reads
Date: Tue, 27 Oct 2026 09:12:33 +0000
Message-ID: <574549.c6437978893@nixpkgs.nixlore.dev>
In-Reply-To: <574549@nixpkgs.nixlore.dev>
References: <574549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574549#issuecomment-6437978893
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NyCodeGHG Ok, I tested in a VM and could get more details. The place where the config is read from seems to depend on whether the user is root or not:

`podman network inspect podman | grep dns_enabled` shows `false`, but:
`sudo podman network inspect podman | grep dns_enabled` shows `true`.

But given (I believe, since it's the whole point of podman) nixos runs podman containers using a regular user, they see the first one (unless I set `virtualisation.containers.containersConf.settings.network.network_config_dir` as I mentioned before).
