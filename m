From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oo7-service: init
Date: Fri, 10 Jul 2026 03:25:00 +0000
Message-ID: <526624.rc3556181496@nixpkgs.nixlore.dev>
In-Reply-To: <526624.patch.0b7b877e9afc@nixpkgs.nixlore.dev>
References: <526624@nixpkgs.nixlore.dev> <526624.patch.0b7b877e9afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526624#discussion_r3556181496
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -678,6 +678,19 @@ let
> [...]
> +          enable = lib.mkOption {
> +            default = false;
> +            type = lib.types.bool;
> +            description = ''
> +              If enabled, pam_oo7 will attempt to automatically unlock the
> +              user's default Session Keyring upon login. If the user login password does
> +              not match their keyring password, oo7 will prompt separately
> +              after login.

```suggestion
          enable = lib.mkEnableOption ''
            automatically unlock the user's default session keyring using pam_oo7.
            If the user's login password does not match their keyring password,
            oo7 will prompt separately after login.
```
