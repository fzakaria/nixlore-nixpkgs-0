From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration-ng: harden user-unit migration second pass
Date: Fri, 22 May 2026 21:24:25 +0000
Message-ID: <517768.rc3291283487@nixpkgs.nixlore.dev>
In-Reply-To: <517768.rc3289783908@nixpkgs.nixlore.dev>
References: <517768@nixpkgs.nixlore.dev> <517768.rc3289783908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517768#discussion_r3291283487
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -322,6 +322,7 @@ in
>          description = "Run user-specific NixOS activation";
>          script = config.system.userActivationScripts.script;
>          unitConfig.ConditionUser = "!@system";
> +        unitConfig.DefaultDependencies = false;

> I understand the problem the commit message describes. What I don't understand is how this fixes it. I don't see how it has any effect on that behavior whatsoever.

`DefaultDependencies` removes the dependency of `nixos-activation.service` on `default.target`, no?
As a result, when stc-ng restarts default.target (as it restarts all active units) it no longer starts nixos-activation.service.

Reversing this change breaks `nixosTests.user-activation-scripts` fwiw.

> Uh, there isn't a system-wide nixos-activation.service?

Apologies, I confused this one with `initrd-nixos-activation` upon reading the code :melting_face: :clown_face: 

Yeah, scratch the part with it being analogous. But in my understanding this still fixes the problem though, no?
