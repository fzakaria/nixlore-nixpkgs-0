From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1: fix build after 3.0.19 patch update
Date: Thu, 29 Jan 2026 14:13:00 +0000
Message-ID: <485055.rc2741861619@nixpkgs.nixlore.dev>
In-Reply-To: <485055.patch.61e7d035d398@nixpkgs.nixlore.dev>
References: <485055@nixpkgs.nixlore.dev> <485055.patch.61e7d035d398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485055#discussion_r2741861619
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -417,7 +417,10 @@ in
>        ./1.1/nix-ssl-cert-file.patch
>  
>        (
> -        if stdenv.hostPlatform.isDarwin then ./use-etc-ssl-certs-darwin.patch else ./use-etc-ssl-certs.patch
> +        if stdenv.hostPlatform.isDarwin then

I'm surprised that both this and the version in #485046 pass nixmft, or do both branches use different versions of the formatter?
