From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Mon, 10 Aug 2026 15:19:55 +0000
Message-ID: <550774.rc3750848019@nixpkgs.nixlore.dev>
In-Reply-To: <550774.patch.08b7947430ac@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev> <550774.patch.08b7947430ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#discussion_r3750848019
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +    uv
> +    python311
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ xdg-utils ];
> +
> +  # The zeromq npm package ships prebuilt native addons which are unreliable
> +  # (e.g. broken on aarch64-darwin), so the addon is built from source against
> +  # nixpkgs' libzmq instead.

I have never said that and you said you do not have a macOS machine available

```suggestion
  # The zeromq npm package ships prebuilt native addons, so the addon is built
  # from source against nixpkgs' libzmq instead.
```

We just want to ensure the provenance of the entire build is from source
