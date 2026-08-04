From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Tue, 04 Aug 2026 19:23:44 +0000
Message-ID: <495303.rc3715532586@nixpkgs.nixlore.dev>
In-Reply-To: <495303.patch.f894d420f4d0@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev> <495303.patch.f894d420f4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#discussion_r3715532586
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
> @@ -0,0 +1,127 @@
> [...]
> +    attrsOf
> +    str
> +    submodule
> +    ;
> +  inherit (pkgs) writeText;
> +in
> +{
> +  options.testing.hardcoded-secret = mkOption {

in practice, i think it may be common for modules to have options not specific to a given instance like the `options.testing.hardcoded-secret.<name>` here.

if we were to add those later tho, i would imagine that in the case of this current module one would then want to move the current `options.testing.hardcoded-secret` down.

i'm not sure nixos has a great way of moving options down tho (renamed options are expected to not simultaneously exist as the new of a new option), so in that sense, i think it could be helpful to complicate this module like that already, maybe like my earlier [example](https://github.com/NixOS/nixpkgs/pull/506343/changes#diff-ef033c3c9dfe634dd4478a7eba6ca454fc5ef267a83475c85489eba321fb3f4aR36-R41) there.
