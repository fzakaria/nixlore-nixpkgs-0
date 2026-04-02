From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Thu, 02 Apr 2026 18:27:09 +0000
Message-ID: <501334.rc3029641070@nixpkgs.nixlore.dev>
In-Reply-To: <501334.rc3029587880@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev> <501334.rc3029587880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#discussion_r3029641070
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -49,17 +63,25 @@ stdenv.mkDerivation rec {
>  
>    outputs = [
>      "out"
> +    "bin"

I don't want packages that link against `libmpi` to also depend on all the bins. However, `meta.outputsToInstall` should surely just be `bin` now. I can fix that.
