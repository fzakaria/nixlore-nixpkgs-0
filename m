From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs (attribute 'antennas' missing)
Date: Thu, 30 Oct 2025 09:40:11 +0000
Message-ID: <456930.c3466972202@nixpkgs.nixlore.dev>
In-Reply-To: <456930@nixpkgs.nixlore.dev>
References: <456930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456930#issuecomment-3466972202
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> running the command
> 
> `nix-env --upgrade --show-trace`

That's not a repro, what do you want us to do with that? It seems you are using an alias from the deprecated `nodePackages` derivation, which is failing due to missing package that have been dropped in https://github.com/NixOS/nixpkgs/pull/336395. My recommendation is that you open a PR to remove the antennas mention, and review the packages you've installed locally to remove the deprecated ones – and maybe [stop using `nix-env`](https://stop-using-nix-env.privatevoid.net/).
