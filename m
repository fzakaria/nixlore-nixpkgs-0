From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: add restartTrigger for env file
Date: Thu, 10 Sep 2026 12:54:33 +0000
Message-ID: <534319.rc3979256832@nixpkgs.nixlore.dev>
In-Reply-To: <534319.rc3948936768@nixpkgs.nixlore.dev>
References: <534319@nixpkgs.nixlore.dev> <534319.rc3948936768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534319#discussion_r3979256832
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -105,6 +105,9 @@ in
>        environment = {
>          HOME = "/var/lib/private/newt";
>        };
> +      # restart on rebuild if the env file has changed
> +      restartTriggers = [ cfg.environmentFile ];

A secret manager agnostic solution that does not involve forcing all secret managers to use paths that change whenever the content changes would likely require teaching `pkgs/by-name/sw/switch-to-configuration-ng` to be aware of the contents of files referenced in the unit. Not sure what security implications this would have, i suppose most people are invoking the switch program as root anyway?

There's also an edgecase where envfiles may be generated in `ExecStartPre` and be prefixed with a `-` so it will not be loaded until `ExecStart`, in which case the contents would practially be impossible to check. But I suppose such edgecases can be left unhandled as long as it's documented well.

I took a peek around agenix, seems like the restart-units-on-secret-changes thing is still an open issue: https://github.com/ryantm/agenix/issues/84. But if both agenix and sops-nix were to have such fields, it's probably not impossible to design some sort of interface between them, so that you could mark the envfile as a pluggable secret of sorts, and then agenix/sops-nix could fill in a restart trigger through said interface.

In either case though, I don't think this is doable as a small quickfix. Might be a project big enough that it would warrant an RFC, especially the latter one.
