From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run0-sudo-shim: init at 1.3.1
Date: Sun, 14 Jun 2026 11:10:33 +0000
Message-ID: <531037.rc3409436757@nixpkgs.nixlore.dev>
In-Reply-To: <531037.rc3404533660@nixpkgs.nixlore.dev>
References: <531037@nixpkgs.nixlore.dev> <531037.rc3404533660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531037#discussion_r3409436757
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

Gave it a bunch more thought and i came to about this:

The threat model is: someone has arbitrary code execution and can modify the `PATH` env var.

one could then replace `run0` with a modified one that'll inject a malicious command for local priv. escalation. This could be fixed with the wrapper approach, _but_ one could also just replace the shim itself with a malicious one as a user will most likely call it from `PATH`. so we would essentially be closing the backdoor to a barn while the front is still wide open. 

Therefore i think its not useful to do as it just gives a false sense of security. If someone's threat model somehow requires this they can build the wrapper themselves.
