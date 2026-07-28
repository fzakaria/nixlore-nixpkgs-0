From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-with-addons: avoid empty path segment in `LD_LIBRARY_PATH`
Date: Tue, 28 Jul 2026 00:50:08 +0000
Message-ID: <545592.rc3661963612@nixpkgs.nixlore.dev>
In-Reply-To: <545592.patch.eb0ce37186bb@nixpkgs.nixlore.dev>
References: <545592@nixpkgs.nixlore.dev> <545592.patch.eb0ce37186bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545592#discussion_r3661963612
X-GitHub-Login: Vonfry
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

Move the let block to the top so that the diff and nix indention are more readable.
