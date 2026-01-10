From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 15:01:43 +0000
Message-ID: <478575.rc2678737079@nixpkgs.nixlore.dev>
In-Reply-To: <478575.patch.a6276debdd09@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.patch.a6276debdd09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678737079
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
> @@ -18,163 +18,176 @@
> [...]
> +        ln -s "$out/$pname/bin/remote-dev-server-wrapped.sh" $out/bin/$pname-remote-dev-server
> +        ln -s "$item/share/applications" $out/share
> +
> +        runHook postInstall
> +      '';
> +
> +      meta = oldMeta // {
> +        mainProgram = finalAttrs.pname;

Again, this shouldn't use the _final_ `pname`, because the `mainProgram` shouldn't change if `pname` gets overridden.
