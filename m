From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: set pname and version
Date: Wed, 08 Oct 2025 18:29:46 +0000
Message-ID: <448051.c3382742845@nixpkgs.nixlore.dev>
In-Reply-To: <448051@nixpkgs.nixlore.dev>
References: <448051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448051#issuecomment-3382742845
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm also wondering why it has a granular `inherit` from `meta` instead of just `inherit (prismlauncher') meta`.
> 
> Inheriting all of meta includes attributes like `meta.pos`, which will not be accurate to the current derivation (as usually they're generated automatically) and break expected functionality like `:e` in `nix repl` and `nix edit`

These are the only attributes I see in meta, just wanted to double check that none of these should be inherited.
```
> nix eval .#prismlauncher-unwrapped.meta --apply builtins.attrNames
[ "available" "broken" "changelog" "description" "homepage" "insecure" "license" "longDescription" "mainProgram" "maintainers" "name" "outputsToInstall" "platforms" "position" "unfree" "unsupported" ]
```
I wonder if applying `removeAttrs` would be more appropriate here?
