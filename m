From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Fri, 04 Dec 2026 21:26:18 +0000
Message-ID: <597441.rc4806161095@nixpkgs.nixlore.dev>
In-Reply-To: <597441.patch.e1a9b2941216@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.patch.e1a9b2941216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4806161095
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -584,21 +595,18 @@ let
> [...]
> -            printf 'Y\n' | lego migrate --account-only --path .
> +          # Saftey belt: check whether the account key exists.
> +          # If not, something went wrong and we could run into concurrency and permssion issues here,
> +          # when lego run would try to create the account
> +          if [ ! -n "$(find accounts -name '${
> +            lib.escapeShellArg (if (data.email != null) then data.email else placeholderEmail)
> +          }.key')" ]; then
> +            echo "The account key doesn't exist even though it should have been created by acme-account-${accountHash}.service"

nit: log to stderr like below
```suggestion
            echo >&2 "The account key doesn't exist even though it should have been created by acme-account-${accountHash}.service"
```
