From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Festival support with modules programs and service
Date: Tue, 30 Jun 2026 07:04:27 +0000
Message-ID: <536089.rc3496793087@nixpkgs.nixlore.dev>
In-Reply-To: <536089.rc3487939124@nixpkgs.nixlore.dev>
References: <536089@nixpkgs.nixlore.dev> <536089.rc3487939124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536089#discussion_r3496793087
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/festival.nix b/nixos/modules/services/audio/festival.nix
> @@ -0,0 +1,151 @@
> [...]
> +    extraSiteInit = mkOption {
> +      type = types.lines;
> +      default = "";
> +      description = ''
> +        Extra Scheme expressions appended to {file}`siteinit.scm` for the server
> +        package. Evaluated after the port setting.
> +        Useful for access control variables such as `server_access_list`,
> +        `server_deny_list`, and `server_passwd`.

so, from the nix side, if the software in question were to support some 'password file' option, that might help.
otherwise, i guess if on our end we expose such an option then like pass it in to their password option thru cat, that could work as well. (-> implies promoting the setting to an option on our end)

if both those were to fail somehow, i guess we could at least document these considerations to make users aware of this risk and why we aren't as worried about it.
