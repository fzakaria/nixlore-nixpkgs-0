From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Thu, 02 Apr 2026 19:03:01 +0000
Message-ID: <501334.rc3029809637@nixpkgs.nixlore.dev>
In-Reply-To: <501334.rc3029587880@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev> <501334.rc3029587880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#discussion_r3029809637
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -49,17 +63,25 @@ stdenv.mkDerivation rec {
>  
>    outputs = [
>      "out"
> +    "bin"

> I don't want packages that link against libmpi to also depend on all the bins

It won't change the runtime closure size since you need to "mpirun" eventually. I do not see the advantage of splitting "bin" into a separate output.
