From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 12 Oct 2026 20:56:06 +0000
Message-ID: <552103.rc4252248599@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4243333991@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4243333991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4252248599
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
> @@ -0,0 +1,205 @@
> [...]
> +        after = [ "stalwart.service" ];
> +        serviceConfig =
> +          let
> +            shortBashScript = script: "${lib.getExe pkgs.bash} -c ${lib.escapeShellArg script}";
> +          in
> +          {
> +            Type = "oneshot";
> +            LoadCredential =

good catch!
