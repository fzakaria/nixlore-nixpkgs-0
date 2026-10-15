From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emiluaPlugins.qt6: fix build
Date: Thu, 15 Oct 2026 23:08:24 +0000
Message-ID: <574515.rc4289179893@nixpkgs.nixlore.dev>
In-Reply-To: <574515.patch.f51cd8b74046@nixpkgs.nixlore.dev>
References: <574515@nixpkgs.nixlore.dev> <574515.patch.f51cd8b74046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574515#discussion_r4289179893
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/emilua-plugins/qt6/default.nix b/pkgs/development/emilua-plugins/qt6/default.nix
> @@ -32,6 +32,11 @@ stdenv.mkDerivation rec {
>      hash = "sha256-Ch99ntLreiOjACxyJVR4174sHJT8EYXzDGPdysqmBXM=";
>    };
> 
> +  patches = [
> +    # std::mutex and std::lock_guard are used here without <mutex>.
> +    ./missing-mutex-include.patch
> +  ];
> +

`sed -i` in `postPatch` would have worked too I guess.
