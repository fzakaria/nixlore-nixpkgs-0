From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir: simplifiy generic builder and overriding
Date: Mon, 27 Oct 2025 16:18:43 +0000
Message-ID: <453635.c3452158221@nixpkgs.nixlore.dev>
In-Reply-To: <453635@nixpkgs.nixlore.dev>
References: <453635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453635#issuecomment-3452158221
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@VasiliyS You should use the [overrideAttrs pattern](https://nixos.org/manual/nixpkgs/unstable/#sec-pkg-overrideAttrs) now, instead of override, for both erlang and elixir if you need different versions. 

You can technically import the generic builder as your example implies, but I don't consider that a public interface.

Given that your examples aren't appreciably changing the versions from unstable, my personal recommendation is to use the versions as provided with:

```nix
let
  beamPackages = pkgs.beam.packages.erlang_28.extend (_: prev: { elixir = prev.elixir_1_19; });
in
  beamPackages.elixir
```

Then use flake inputs or nix pinning to control when you upgrade.
