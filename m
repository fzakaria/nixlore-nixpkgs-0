From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/utils: Add support for LoadCredential= with genJqSecretsReplacementSnippet
Date: Sat, 18 Oct 2025 12:09:36 +0000
Message-ID: <453185.rc2442349401@nixpkgs.nixlore.dev>
In-Reply-To: <453185.patch.b615f1825dd7@nixpkgs.nixlore.dev>
References: <453185@nixpkgs.nixlore.dev> <453185.patch.b615f1825dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453185#discussion_r2442349401
X-GitHub-Login: Scrumplex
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

What do you think about putting all args into an attrset?
i.e.

```suggestion
    genJqSecretsReplacementSnippet =
      {
        attr ? "_secret",
        loadCredential ? false,
        input,
        output,
      }:
```
