From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flac2mp3: init at 1.0.1
Date: Sat, 28 Feb 2026 19:57:38 +0000
Message-ID: <494902.rc2867831080@nixpkgs.nixlore.dev>
In-Reply-To: <494902.rc2867683150@nixpkgs.nixlore.dev>
References: <494902@nixpkgs.nixlore.dev> <494902.rc2867683150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494902#discussion_r2867831080
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac2mp3/package.nix b/pkgs/by-name/fl/flac2mp3/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath finalAttrs.passthru.runtimeDeps}
> +  '';
> +
> +  passthru = {
> +    inherit runtimeDeps;
> +  };
> +
> +  meta = with lib; {

To add, using `with lib;` [is discouraged](https://nix.dev/guides/best-practices#with-scopes). You should be able change it to `meta = {` without a problem.

Happy to also approve, once that's removed.
