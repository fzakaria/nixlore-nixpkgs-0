From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvsneslib: 4.2.0 -> 4.8.0
Date: Mon, 07 Dec 2026 13:45:36 +0000
Message-ID: <596844.rc4826208674@nixpkgs.nixlore.dev>
In-Reply-To: <596844.rc4816883936@nixpkgs.nixlore.dev>
References: <596844@nixpkgs.nixlore.dev> <596844.rc4816883936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596844#discussion_r4826208674
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pvsneslib/package.nix b/pkgs/by-name/pv/pvsneslib/package.nix
> @@ -3,79 +3,71 @@
> [...]
> +    hash = "sha256-buk4U/h65tnIl0obEXz6E8iS8CuEsX6+IGKZHRb7YyQ=";
>      fetchSubmodules = true;
>    };
>  
>    nativeBuildInputs = [
> -    gcc
>      cmake
> +    which

It actually is needed for the darwin build, configure falls back to gcc when which cc returns nothing, but there's an `which: not found` in the log. `compiler/tcc/configure` does `cc=$(which cc)`

stdenv has gcc so linux continues, but darwin fails with `gcc: command not found`.
