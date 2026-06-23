From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fprintd: Add separate enablePam option to fprintd service
Date: Tue, 23 Jun 2026 21:54:49 +0000
Message-ID: <533026.rc3463175539@nixpkgs.nixlore.dev>
In-Reply-To: <533026.rc3461358312@nixpkgs.nixlore.dev>
References: <533026@nixpkgs.nixlore.dev> <533026.rc3461358312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533026#discussion_r3463175539
X-GitHub-Login: GrimmTheShrimp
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

I don't quite understand the need for `"attention"`. As a way for `true` to silence the warning? If we intend to migrate users away from a global enable (and eventually remove the global enable), warning on *any* use of the global enable seems fine to me?
