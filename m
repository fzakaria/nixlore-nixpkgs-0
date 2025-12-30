From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add security.run0 module
Date: Tue, 30 Dec 2025 14:06:45 +0000
Message-ID: <468166.rc2653083482@nixpkgs.nixlore.dev>
In-Reply-To: <468166.rc2595233072@nixpkgs.nixlore.dev>
References: <468166@nixpkgs.nixlore.dev> <468166.rc2595233072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468166#discussion_r2653083482
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
> @@ -0,0 +1,46 @@
> [...]
> +    enableSudoAlias = lib.mkEnableOption "make {command}`sudo` an alias to {command}`run0`.";
> +  };
> +
> +  config = {
> +    assertions = [
> +      {
> +        assertion =
> +          cfg.enableSudoAlias -> (!config.security.sudo.enable && !config.security.sudo-rs.enable);

@arianvp while i completely agree with you, to such an extent that i have done something [somewhat](https://github.com/finix-community/finix/blob/c8ffab7dd57f6b240bd62cb6cf5c76ecfef54379/modules/providers/privileges/default.nix#L24) [similar](https://github.com/finix-community/finix/blob/c8ffab7dd57f6b240bd62cb6cf5c76ecfef54379/modules/programs/sudo/providers.privileges.nix#L5) to your proposal, i would suggest that random PRs aren't a good place to nitpick for larger structural changes to nixos...

if you want to discuss possible implementations of what you are talking about, it even just hack on a minimal nix based os codebase for the purpose of more easily trying your ideas out i would be happy to have you play around with [finix](https://github.com/finix-community/finix) and see what positive changes like the one you mention here that we can implement in nixos.
