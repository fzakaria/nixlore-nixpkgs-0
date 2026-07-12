From: "StealthBadger747" <StealthBadger747@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headplane: 0.6.3 -> 0.7.0, inherit headplane-agent from headplane, nixos/headplane: clean up deprecated options
Date: Sun, 12 Jul 2026 16:26:52 +0000
Message-ID: <538802.rc3566673705@nixpkgs.nixlore.dev>
In-Reply-To: <538802.patch.a75101a46ba4@nixpkgs.nixlore.dev>
References: <538802@nixpkgs.nixlore.dev> <538802.patch.a75101a46ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538802#discussion_r3566673705
X-GitHub-Login: StealthBadger747
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -129,6 +129,15 @@ in
>            headscale = mkOption {
>              type = types.submodule {
>                options = {
> +                api_key_path = mkOption {
> +                  type = types.nullOr types.path;
> +                  default = null;
> +                  description = ''
> +                    Path to a file containing a Headscale pre-auth key for the agent.

```suggestion
                    Path to a file containing a Headscale API key.
                    Required for OIDC authentication and the Headplane agent.
```

Perhaps this instead since headplane now uses a headscale API key to create an auth key for the agent.
