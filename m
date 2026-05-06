From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Wed, 06 May 2026 19:35:03 +0000
Message-ID: <509697.rc3196968863@nixpkgs.nixlore.dev>
In-Reply-To: <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r3196968863
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/get-env.sh b/pkgs/stdenv/get-env.sh
> @@ -0,0 +1,306 @@
> [...]
> +        __dumpEnv | __rewriteOutputs > "${__output}/env"
> +        mkdir "${__output}/bin"
> +        __dumpRc  | __rewriteOutputs > "${__output}/bin/setup"
> +        chmod +x "${__output}/bin/setup"
> +        __done=1
> +    else
> +        echo -n >> "$__output"
> +    fi

- iiuc `setup` doesn't just "set up" (and exit) but launches the shell. This should perhaps be called `run-shell` instead?
- it seems that this won't give access to `setup.sh` functions like `configurePhase`, unless you've made modifications since pulling this code from `nix`. (perhaps this is more of an implementation issue than an interface issue, i.e. could be fixed later without changes to `nix`?)
