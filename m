From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-with-addons: avoid empty path segment in `LD_LIBRARY_PATH`
Date: Tue, 28 Jul 2026 15:03:55 +0000
Message-ID: <545592.rc3666674673@nixpkgs.nixlore.dev>
In-Reply-To: <545592.rc3661963612@nixpkgs.nixlore.dev>
References: <545592@nixpkgs.nixlore.dev> <545592.rc3661963612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545592#discussion_r3666674673
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
> @@ -32,29 +32,34 @@ symlinkJoin {
> [...]
> -      rm $file
> -      cp ${fcitx5}/$file $file
> -      substituteInPlace $file --replace-fail ${fcitx5} $out
> -    done
> -    popd
> -  '';
> +  postBuild =
> +    let

I made some adjustments, do you feel it's better?
