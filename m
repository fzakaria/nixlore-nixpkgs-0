From: "jmmv" <jmmv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent-switcher: init at 1.0.1 (plus shtk: init shtk at 1.7)
Date: Mon, 16 Feb 2026 22:49:39 +0000
Message-ID: <487983.rc2814286560@nixpkgs.nixlore.dev>
In-Reply-To: <487983.rc2791591006@nixpkgs.nixlore.dev>
References: <487983@nixpkgs.nixlore.dev> <487983.rc2791591006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487983#discussion_r2814286560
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

Actually changed this to XDG_RUNTIME_DIR per a discussion in https://mastodon.online/@QuaternionCats@sleeping.town/116062963709953440 and me reviewing the XDG guidelines.
