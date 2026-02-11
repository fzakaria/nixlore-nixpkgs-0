From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent-switcher: init at 1.0.1 (plus shtk: init shtk at 1.7)
Date: Wed, 11 Feb 2026 06:54:37 +0000
Message-ID: <487983.rc2791699470@nixpkgs.nixlore.dev>
In-Reply-To: <487983.rc2791591006@nixpkgs.nixlore.dev>
References: <487983@nixpkgs.nixlore.dev> <487983.rc2791591006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487983#discussion_r2791699470
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/ssh-agent-switcher.nix b/nixos/modules/services/security/ssh-agent-switcher.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    environment.loginShellInit = ''
> +      if [ -n "$SSH_CONNECTION" ]; then
> +        ${cfg.package}/bin/ssh-agent-switcher --daemon 2>/dev/null || true
> +        export SSH_AUTH_SOCK="/tmp/ssh-agent.$USER"

FWIW. The ssh on my system uses `/home/dpc/.ssh/agent/s.VTNpydtnn1.sshd.kn8hm26RLg`

The path limit for unix sockets is something like 120 characters IIRC, so someone would have to have like >60 character username. BTW. I've seen this problem being hit when a proper `TMPDIR` is used on MacOS, as MacOS introduced randomized, rotating uuid-based tmp directories.
