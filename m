From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Fri, 04 Dec 2026 10:43:53 +0000
Message-ID: <597441.rc4798728328@nixpkgs.nixlore.dev>
In-Reply-To: <597441.patch.e1a9b2941216@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.patch.e1a9b2941216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4798728328
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -584,21 +593,18 @@ let
> [...]
> -          if [ -n "$(find accounts -path '*/keys/*.key' -print -quit)" ]; then
> -            printf 'Y\n' | lego migrate --account-only --path .
> +          # Saftey belt: check whether the account key exists.
> +          # If not, something went wrong and we could run into concurrency and permssion issues here,
> +          # when lego run would try to create the account
> +          if [ ! -n "$(find accounts -name '${
> +            if (data.email != null) then data.email else placeholderEmail
> +          }.key')" ]; then

Use `lib.escapeShellArg` for the email address.
