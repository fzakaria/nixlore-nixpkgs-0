From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Mon, 10 Aug 2026 15:20:42 +0000
Message-ID: <550774.rc3750854831@nixpkgs.nixlore.dev>
In-Reply-To: <550774.patch.08b7947430ac@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev> <550774.patch.08b7947430ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#discussion_r3750854831
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +    (cd packages/ai && tsgo -p tsconfig.build.json)
> +    npm --workspace packages/agent run build
> +    npm --workspace packages/coding-agent run build
> +
> +    # Build the zeromq native addon from source against nixpkgs' libzmq; the
> +    # prebuilt addons shipped by the npm package are unreliable (e.g. broken on
> +    # aarch64-darwin). Strip the vcpkg call (which would fetch and build its own
> +    # libzmq) and let zeromq's own cmake-ts build do the rest, fully offline.

Same, not sure what is the basis of this claim

```suggestion
    # Build the zeromq native addon from source against nixpkgs' libzmq;
    # Strip the vcpkg call (which would fetch and build its own
    # libzmq) and let zeromq's own cmake-ts build do the rest, fully offline.
```
