From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration-ng: harden user-unit migration second pass
Date: Fri, 22 May 2026 23:17:04 +0000
Message-ID: <517768.rc3291593072@nixpkgs.nixlore.dev>
In-Reply-To: <517768.rc3289783908@nixpkgs.nixlore.dev>
References: <517768@nixpkgs.nixlore.dev> <517768.rc3289783908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517768#discussion_r3291593072
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -322,6 +322,7 @@ in
>          description = "Run user-specific NixOS activation";
>          script = config.system.userActivationScripts.script;
>          unitConfig.ConditionUser = "!@system";
> +        unitConfig.DefaultDependencies = false;

> `DefaultDependencies` removes the dependency of `nixos-activation.service` on `default.target`, no?
As a result, when stc-ng restarts `default.target` (as it restarts all active units) it no longer starts `nixos-activation.service`.

No, there is no such default dependency. The `Wants` dependency that `default.target` has on `nixos-activation.service` is created a couple lines down with `wantedBy = [ "default.target" ];`, which is obviously not eliminated by `DefaultDependencies = false;`. And there is no `Wants` dependency from `nixos-activation.service` on `default.target`. There is an *ordering* dependency though; a `target` unit  has an `After` dependency on any unit that it has a `Wants` dependency on, and that ordering is eliminated by `DefaultDependencies = false;` on either unit. But that ordering has nothing to do with how `stc` decides which units to start.

> Reversing this change breaks `nixosTests.user-activation-scripts` fwiw.

Interesting. That is likely for a very different reason, such as maybe an ordering cycle introduced by that default ordering w.r.t. `target` units that I mentioned.

> Now I'm wondering, does it still get pulled in during boot then?

That is what `wantedBy = [ "default.target" ];` does, assuming you mean "when the user logs in" when you say "during boot" , since this is the user manager not the system manager.
