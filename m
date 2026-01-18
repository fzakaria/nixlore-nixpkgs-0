From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add SPIRE NixOS Module
Date: Sun, 18 Jan 2026 22:57:15 +0000
Message-ID: <481447.rc2702794375@nixpkgs.nixlore.dev>
In-Reply-To: <481447.patch.e5d8795180eb@nixpkgs.nixlore.dev>
References: <481447@nixpkgs.nixlore.dev> <481447.patch.e5d8795180eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481447#discussion_r2702794375
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/spire.nix b/nixos/tests/spire.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +    agent = {
> +      virtualisation.credentials = {
> +        "spire.join_token".source = "./join_token";
> +        "spire.trust_bundle".source = "./trust_bundle";
> +      };
> +
> +      systemd.services.spire-agent.serviceConfig.ImportCredential = [

I'm wondering i we should move this into the NixOS module.  systemd credentials to pass join tokens to agents is very useful
