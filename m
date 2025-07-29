From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: 0.4.0 -> 0.10.0
Date: Tue, 29 Jul 2025 21:17:46 +0000
Message-ID: <428916.rc2241037927@nixpkgs.nixlore.dev>
In-Reply-To: <428916.patch.2dfd443beb8f@nixpkgs.nixlore.dev>
References: <428916@nixpkgs.nixlore.dev> <428916.patch.2dfd443beb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428916#discussion_r2241037927
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -6,37 +6,73 @@
> [...]
> +      --zsh <($out/bin/codex completion zsh)
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/codex \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          python3

Does it not work if `python3` is included in `buildInputs`? Those are also available at runtime.
