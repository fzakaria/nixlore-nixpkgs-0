From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent-switcher: init at 1.0.1 (plus shtk: init shtk at 1.7)
Date: Wed, 11 Feb 2026 16:08:16 +0000
Message-ID: <487983.rc2794139440@nixpkgs.nixlore.dev>
In-Reply-To: <487983.patch.e62354452eb7@nixpkgs.nixlore.dev>
References: <487983@nixpkgs.nixlore.dev> <487983.patch.e62354452eb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487983#discussion_r2794139440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/ssh-agent-switcher.nix b/nixos/modules/services/security/ssh-agent-switcher.nix
> @@ -0,0 +1,44 @@
> [...]
> +    environment.systemPackages = [ cfg.package ];
> +
> +    environment.loginShellInit = ''
> +      if [ -n "$SSH_CONNECTION" ]; then
> +        mkdir -p "''${XDG_STATE_HOME-$HOME/.local/state}"
> +        export SSH_AUTH_SOCK="''${XDG_STATE_HOME-$HOME/.local/state}/ssh-agent-switcher.sock"
> +        ${cfg.package}/bin/ssh-agent-switcher --daemon --socket-path="$SSH_AUTH_SOCK" \
> +            2>/dev/null || true

```suggestion
        ${lib.getExe cfg.package} --daemon --socket-path="$SSH_AUTH_SOCK" \2>/dev/null || true
```
