From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] losslesscut: 3.69.0 -> 3.70.1; fix update script; use dynamic patching
Date: Sun, 25 Oct 2026 21:31:49 +0000
Message-ID: <578801.rc4372518627@nixpkgs.nixlore.dev>
In-Reply-To: <578801.rc4372492218@nixpkgs.nixlore.dev>
References: <578801@nixpkgs.nixlore.dev> <578801.rc4372492218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578801#discussion_r4372518627
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -57,10 +38,51 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    postPatch = ''
> +    # Catch unreplaced files
> +    catchUnreplacedFiles() {
> +      local _pattern="$1"
> +      shift
> +      local _status=0
> +      local _unreplacedFiles

also status can be `declare -i status=0` and then even shellcheck won't complain about that variable unquoted
