From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Mon, 26 Jan 2026 20:24:48 +0000
Message-ID: <479322.rc2729127332@nixpkgs.nixlore.dev>
In-Reply-To: <479322.rc2704128216@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev> <479322.rc2704128216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#discussion_r2729127332
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -175,21 +174,20 @@ let
> [...]
>            # Don't patch #!/interpreter because it leads to retained
>            # dependencies on the bootstrapTools in the final stdenv.
>            dontPatchShebangs=1
>            ${commonPreHook}
>          '';
> -        shell = "${bootstrapTools}/bin/bash";
> -        initialPath = [ bootstrapTools ];
> +        shell = "${stage0.bash}/bin/bash";

How about

```suggestion
        shell = lib.getExe' stage0.bash "bash";
```

That being said, it probably makes sense for whatever defines `stage0.bash` to at the very least override the `mainProgram` to bash with `lib.overrideDerivation`
