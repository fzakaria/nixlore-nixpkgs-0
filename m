From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fprintd: Add separate enablePam option to fprintd service
Date: Tue, 23 Jun 2026 22:18:20 +0000
Message-ID: <533026.rc3463280589@nixpkgs.nixlore.dev>
In-Reply-To: <533026.rc3461358312@nixpkgs.nixlore.dev>
References: <533026@nixpkgs.nixlore.dev> <533026.rc3461358312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533026#discussion_r3463280589
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
> @@ -49,6 +63,18 @@ in
> [...]
> +      local privilege escalation as described in CVE-2024-37408.
> +
> +      This setting enables fprint authorization for PAM services that cannot
> +      guarentee user attention.
> +      You should disable this option and instead explicitly enable
> +      security.pam.services.<name>.fprintAuth for services which
> +      can properly ensure user attention.
> +      See https://github.com/NixOS/nixpkgs/issues/442117

There are tree possible settings -- an unsafe "use fprintAuth for all PAM services" (which we should warn about),  a safe "use fprintAuth for PAM services that specifically opt-in because they always grab the user's attention", and the third option of "don't enable fprintAuth without explicit per-service override".

Right now the `enablePam` option just handles the first and last of those options, but I think for 27.05 the default should be that middle option.
