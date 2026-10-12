From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Mon, 12 Oct 2026 20:17:02 +0000
Message-ID: <512785.rc4251968890@nixpkgs.nixlore.dev>
In-Reply-To: <512785.rc4251373638@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev> <512785.rc4251373638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#discussion_r4251968890
X-GitHub-Login: leana8959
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

Indeed, I didn't know people changed it since my original PR, nice catch :). Originally I thought it's useful to nudge people into using the db in a given nixpkgs, but I don't have particular objection with removing the `mkForce`.
