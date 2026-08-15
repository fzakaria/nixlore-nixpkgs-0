From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omniwm: init at 0.6.3
Date: Sat, 15 Aug 2026 18:39:35 +0000
Message-ID: <553034.rc3789997699@nixpkgs.nixlore.dev>
In-Reply-To: <553034.patch.622f9b32a385@nixpkgs.nixlore.dev>
References: <553034@nixpkgs.nixlore.dev> <553034.patch.622f9b32a385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553034#discussion_r3789997699
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  nativeBuildInputs = [ libarchive ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/Applications/
> +    cp -r "$PWD" $out/Applications/

this is functional because the working dir happens to be OmniWM.app but i think it should be more explicit/less terse. one way to do that would be adding `sourceRoot = "OmniWM.app";` to the derivation then calling `cp -r . "$out/Applications/OmniWM.app"` explicitly, similar to how [raycast does it](https://github.com/NixOS/nixpkgs/blob/0e251e24a4f24e036a084b6b4b2d2491af4167f4/pkgs/by-name/ra/raycast/package.nix#L30)
