From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromRadicle: init
Date: Sun, 17 Aug 2025 18:02:40 +0000
Message-ID: <434360.rc2280969371@nixpkgs.nixlore.dev>
In-Reply-To: <434360.rc2280966192@nixpkgs.nixlore.dev>
References: <434360@nixpkgs.nixlore.dev> <434360.rc2280966192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434360#discussion_r2280969371
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchradicle/default.nix b/pkgs/build-support/fetchradicle/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +lib.makeOverridable (
> +  {
> +    repo,
> +    node ? null,
> +    rev ? null,
> +    tag ? null,
> +    seed ? "https://seed.radicle.xyz",

Very good point, didn't know about that! So maybe we should default to one of the bootstrap seed nodes? Or not provide a default at all? Would it make sense to maintain a list of well-known seed nodes such that you could do something like `seed = "rosa"` or `seedUrl = "https://seed.example.com"` for custom seeds?
