From: "jmmv" <jmmv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent-switcher: init at 1.0.1 (plus shtk: init shtk at 1.7)
Date: Wed, 11 Feb 2026 06:43:20 +0000
Message-ID: <487983.rc2791668059@nixpkgs.nixlore.dev>
In-Reply-To: <487983.rc2791591006@nixpkgs.nixlore.dev>
References: <487983@nixpkgs.nixlore.dev> <487983.rc2791591006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487983#discussion_r2791668059
X-GitHub-Login: jmmv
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

Yeah, that's the default I picked 3 years ago as it matched whatever OpenSSH was doing at the time.

I can move this to become `~/.ssh/ssh-agent-switcher.socket` or similar, and it does seem like a good idea. The only concern is that Unix sockets have some annoying length limits and I've hit them regularly in tests... but I suppose that's not an issue for real-world scenarios.
