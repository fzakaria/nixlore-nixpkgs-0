From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Thu, 15 Jan 2026 19:34:55 +0000
Message-ID: <479909.rc2695695436@nixpkgs.nixlore.dev>
In-Reply-To: <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r2695695436
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/ssh-tpm-agent.nix b/nixos/modules/services/security/ssh-tpm-agent.nix
> @@ -0,0 +1,164 @@
> [...]
> +        packages = [ cfg.package ];
> +
> +        # System services
> +        services = {
> +          ssh-tpm-genkeys = rec {
> +            description = "SSH TPM Key Generation";
> +            unitConfig = {
> +              Description = description;

```suggestion
          ssh-tpm-genkeys = 
          let
            description = "SSH TPM Key Generation";
          in
          {
            inherit description;
            unitConfig = {
              Description = description;
```

We should avoid using `rec`.
