From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] agda: parameterize agda infrastructure by Agda executable name
Date: Wed, 22 Oct 2025 15:31:31 +0000
Message-ID: <452961.rc2452507489@nixpkgs.nixlore.dev>
In-Reply-To: <452961.patch.ab75be0a25c1@nixpkgs.nixlore.dev>
References: <452961@nixpkgs.nixlore.dev> <452961.patch.ab75be0a25c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452961#discussion_r2452507489
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -203,7 +203,9 @@ in
>    adguardhome = runTest ./adguardhome.nix;
>    aesmd = runTestOn [ "x86_64-linux" ] ./aesmd.nix;
>    agate = runTest ./web-servers/agate.nix;
> -  agda = runTest ./agda.nix;
> +  agda = import ./agda {

## Tangent about nested attrsets in this file

I see this is following the pattern of the rest of the imports in this file; in other files, I would have expected `lib.recurseIntoAttrs` to make the set of tests here built and eval'd by CI.

I don't really understand @roberth's change https://github.com/NixOS/nixpkgs/pull/191540 that introduced this stanza which deals with that...

https://github.com/NixOS/nixpkgs/blob/f991670eceab6a7dcbb8caea67051b983ed5b031/nixos/tests/all-tests.nix#L113-L125
