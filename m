From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Mon, 10 Aug 2026 19:10:51 +0000
Message-ID: <550774.rc3752577303@nixpkgs.nixlore.dev>
In-Reply-To: <550774.patch.08b7947430ac@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev> <550774.patch.08b7947430ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#discussion_r3752577303
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,216 @@
> [...]
> +    # Build the zeromq native addon from source against nixpkgs' libzmq;
> +    # Strip the vcpkg call (which would fetch and build its own libzmq)
> +    # and let zeromq's own cmake-ts build do the rest, fully offline.
> +    sed -i '/run_vcpkg/,/)/d' node_modules/zeromq/CMakeLists.txt
> +    mkdir -p node_modules/zeromq/project_options
> +    cp -r ${projectOptions}/. node_modules/zeromq/project_options/
> +    ${lib.toShellVar "cmakeTsOptions" cmakeTsOptions}
> +    jq --argjson opts "$cmakeTsOptions" '. + $opts' \

Found that this does a shallow merge, better changing to a deep merge to be more robust to upstream changes

```suggestion
    jq --argjson opts "$cmakeTsOptions" '. * $opts' \
```
