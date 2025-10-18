From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/utils: Add support for LoadCredential= with genJqSecretsReplacementSnippet
Date: Sat, 18 Oct 2025 12:31:39 +0000
Message-ID: <453185.rc2442397957@nixpkgs.nixlore.dev>
In-Reply-To: <453185.rc2442349401@nixpkgs.nixlore.dev>
References: <453185@nixpkgs.nixlore.dev> <453185.rc2442349401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453185#discussion_r2442397957
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -330,12 +352,12 @@ let
> [...]
> -    genJqSecretsReplacementSnippet' =
> -      attr: set: output:
> +    genJqSecretsReplacementSnippet =
> +      {
> +        attr ? "_secret",
> +        loadCredential ? false,
> +      }:
> +      set: output:

Generally I think it is good to separate options and data to allow partial application. But I guess the argument goes both ways as there's definitely a tradeoff here. More verbose might be nice, but keeping it in a functional style also has it's merits - generally speaking. In this specific case it wouldn't make a difference at all since there's probably no real usecase for partial application.

I don't really have a strong opinion in this case. If you think it's easier to use that way, we can use the verbose syntax
