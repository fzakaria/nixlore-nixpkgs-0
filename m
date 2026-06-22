From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Mon, 22 Jun 2026 14:31:08 +0000
Message-ID: <532071.rc3453022920@nixpkgs.nixlore.dev>
In-Reply-To: <532071.rc3420263361@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.rc3420263361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3453022920
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -132,7 +140,22 @@ in
>        serviceConfig = {
>          User = cfg.user;
>          Group = cfg.group;
> -        ExecStart = lib.getExe cfg.package;
> +        LoadCredential = [
> +          "API_KEY_PEPPER:${cfg.pepperFile}"
> +        ];
> +        ExecStart = lib.getExe (

I like that writeShellApplication includes shellcheck on the script rather than writing a bare, freeform shell script in a quoted block. Do you have an suggestions on a middle-ground there?
