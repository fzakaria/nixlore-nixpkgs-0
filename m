From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: 25 -> 27
Date: Sat, 28 Mar 2026 14:13:18 +0000
Message-ID: <503803.rc3004875235@nixpkgs.nixlore.dev>
In-Reply-To: <503803.rc3004810649@nixpkgs.nixlore.dev>
References: <503803@nixpkgs.nixlore.dev> <503803.rc3004810649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503803#discussion_r3004875235
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
> @@ -23,29 +24,48 @@
> [...]
> +    tmp=$(mktemp -d)
> +    unzip ${libfmt-meson-patch} -d $tmp
> +    cp -r $tmp/*/* subprojects/fmt-11.2.0
> +  '';
> +
>    postPatch = ''
>      echo '#define OPENVPN_VERSION "3.git:unknown:unknown"
>      #define PACKAGE_GUIVERSION "v${builtins.replaceStrings [ "_" ] [ ":" ] version}"

Given that it is not part of the PR, I would suggest keeping this unchanged and, after this PR's merge, I, as the package maintainer, would apply it separately (together with migration to `finalAttrs`)
