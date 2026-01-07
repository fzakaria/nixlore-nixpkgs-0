From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix GOFLAGS for structuredAttrs
Date: Wed, 07 Jan 2026 20:17:05 +0000
Message-ID: <470709.c3720618979@nixpkgs.nixlore.dev>
In-Reply-To: <470709@nixpkgs.nixlore.dev>
References: <470709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470709#issuecomment-3720618979
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure this would help? [nixos.org/manual/nixpkgs/stable#var-stdenv-checkFlags](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-checkFlags) says the following:
> 
> `A list of strings passed as additional flags to make. Like makeFlags and makeFlagsArray, but only used by the check phase. Unlike with buildFlags, the checkTarget is automatically added to the make invocation in addition to any checkFlags specified.`
> 
> We don't use `make` in the project.

Yep, it's used by buildGoModule to [pass those to the `go test` command](https://github.com/NixOS/nixpkgs/blob/5802aea4b7ea7392caed2039d8d59dbc1f50e0a0/pkgs/build-support/go/module.nix#L304-L315).
