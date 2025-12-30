From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add security.run0 module
Date: Tue, 30 Dec 2025 14:07:52 +0000
Message-ID: <468166.rc2653085588@nixpkgs.nixlore.dev>
In-Reply-To: <468166.rc2595233072@nixpkgs.nixlore.dev>
References: <468166@nixpkgs.nixlore.dev> <468166.rc2595233072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468166#discussion_r2653085588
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

> However, this doesn't have to be solved in this PR. `sudo-rs` module does the same thing (and also annoys me)

ahhh sorry ... i did not see this text before i finished typing mine 😅
