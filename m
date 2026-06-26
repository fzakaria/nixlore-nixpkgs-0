From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Fri, 26 Jun 2026 10:23:18 +0000
Message-ID: <535319.rc3480731081@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc3475948756@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc3475948756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3480731081
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -54,6 +54,16 @@ in
> [...]
> +    extraGroups = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      description = ''
> +        List of additional groups that are assigned to the crowdsec user.
> +
> +        The main usecase for this is to allow reading group readable log files.
> +      '';
> +      defaultText = lib.literalExpression ''[ "systemd-journal" ]'';

>  Also, I'm wondering: I don't think extraGroups is a good idea - we don't want the service to run with the privileges of those services.
> 
> I'd rather recommend providing an inverse helper that uses setfacl to add the crowdsec user (and/or group) to the relevant log files.

That sounds like a good idea. Hm... I'm wondering if I should do that in this PR or in a follow up PR.
