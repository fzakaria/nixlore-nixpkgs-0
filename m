From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Sun, 31 Aug 2025 19:24:37 +0000
Message-ID: <438978.rc2312597190@nixpkgs.nixlore.dev>
In-Reply-To: <438978.patch.beb06d518ee4@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.patch.beb06d518ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r2312597190
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffel-studio-bin/package.nix b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  platform ? "linux-x86-64",
> +  version ? "19.05",
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "eiffelstudio-bin";
> +  version = version;
> +  src = fetchTarball {

nope, you must use Nixpkgs fetchers, that fetch on build and not on eval
```suggestion
  src = fetchzip {
```
