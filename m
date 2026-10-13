From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Tue, 13 Oct 2026 07:26:28 +0000
Message-ID: <512785.rc4255847537@nixpkgs.nixlore.dev>
In-Reply-To: <512785.rc4252896091@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev> <512785.rc4252896091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#discussion_r4255847537
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/command-not-found.nix b/nixos/tests/command-not-found.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nodes.machineWithoutCommandNotFound = { config, ... }: {
> +    assertions = [
> +      {
> +        assertion = !config.programs.command-not-found.enable;
> +        message = "command-not-found should be disabled when the database file is not present.";
> +      }
> +    ];

Why? It can purely be checked as a config evaluation. This was there because there were unintuitive precedence before to catch eval errors.
