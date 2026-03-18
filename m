From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-scheduler-hook: 0.6.1 -> 0.7.2, add updateScript
Date: Wed, 18 Mar 2026 13:20:17 +0000
Message-ID: <501018.rc2953398744@nixpkgs.nixlore.dev>
In-Reply-To: <501018.patch.21518b84270d@nixpkgs.nixlore.dev>
References: <501018@nixpkgs.nixlore.dev> <501018.patch.21518b84270d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501018#discussion_r2953398744
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-scheduler-hook/package.nix b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
> @@ -73,6 +76,16 @@ stdenv.mkDerivation rec {
>      mv subprojects/restclient-cpp/librestclient_cpp.so!(*p) $out/lib
>    '';
>  
> +  passthru = {
> +    updateScript = writeScript "update-nix-scheduler-hook" ''
> +      #!${runtimeShell}
> +      set -eu -o pipefail
> +      latest_version=$(curl -s https://api.github.com/repos/lisanna-dettwyler/nix-scheduler-hook/tags | jq --raw-output '.[0].name' | sed -e 's/^v//')

I'm currently doing pre-releases (major version 0), so I need to query the tags instead of the latest release. Tags queried through this mechanism seem to be in order of creation rather than alphabetical.
