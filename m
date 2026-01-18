From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add SPIRE NixOS Module
Date: Sun, 18 Jan 2026 22:58:53 +0000
Message-ID: <481447.rc2702795491@nixpkgs.nixlore.dev>
In-Reply-To: <481447.rc2702794375@nixpkgs.nixlore.dev>
References: <481447@nixpkgs.nixlore.dev> <481447.rc2702794375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481447#discussion_r2702795491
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

Hmm no this would need upstream support. as setting `join_token_file` unconditionally is not gonna work as it'll then always use the join token attestation method and never other methods
