From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run0-sudo-shim: init at 1.3.1
Date: Fri, 12 Jun 2026 16:17:05 +0000
Message-ID: <531037.rc3404723826@nixpkgs.nixlore.dev>
In-Reply-To: <531037.rc3404533660@nixpkgs.nixlore.dev>
References: <531037@nixpkgs.nixlore.dev> <531037.rc3404533660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531037#discussion_r3404723826
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/run0-sudo-shim/package.nix b/pkgs/by-name/ru/run0-sudo-shim/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  coreutils,
> +  polkit-stdin-agent,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "run0-sudo-shim";

i am still wondering if it is a threat vector to be cared about. considering that depending on the threat model someone having full code execution has plenty of other ways to hijack privilege authentication, like changing path to point to a malicious `<insert tool one might run with elevated priviledges here>`. having some external input might be good to decide that.

I would probably delay that decision and not have a wrapped package till then as removing the unwrapped would be a breaking change but not the other way round (baring downstream consumers)
