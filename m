From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent-switcher: init at 1.0.1 (plus shtk: init shtk at 1.7)
Date: Wed, 11 Feb 2026 06:15:35 +0000
Message-ID: <487983.rc2791591006@nixpkgs.nixlore.dev>
In-Reply-To: <487983.patch.e62354452eb7@nixpkgs.nixlore.dev>
References: <487983@nixpkgs.nixlore.dev> <487983.patch.e62354452eb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487983#discussion_r2791591006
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

Personally, I would not want to put these in `/tmp`. I think openssh rightly changed the default location. At minimum `/tmp` is word-listable on a shared system.
