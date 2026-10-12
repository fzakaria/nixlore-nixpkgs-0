From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Mon, 12 Oct 2026 18:55:39 +0000
Message-ID: <512785.rc4251373638@nixpkgs.nixlore.dev>
In-Reply-To: <512785.r5494866869@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev> <512785.r5494866869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#discussion_r4251373638
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/command-not-found/default.nix b/nixos/tests/command-not-found/default.nix
> @@ -0,0 +1,39 @@
> +{
> +  name = "command-not-found";
> +
> +  nodes.machine =
> +    { lib, ... }:
> +    {
> +      programs.command-not-found = {
> +        dbPath = lib.mkForce (lib.toFile "fake-db" "");

Hmm, why `mkForce`? AIUI, this shouldn't be needed anymore since https://github.com/NixOS/nixpkgs/pull/517324.
