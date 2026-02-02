From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: Fixes issue #131353 (automatic launch-failure)
Date: Mon, 02 Feb 2026 17:40:19 +0000
Message-ID: <473879.rc2755516948@nixpkgs.nixlore.dev>
In-Reply-To: <473879.patch.0af420290b26@nixpkgs.nixlore.dev>
References: <473879@nixpkgs.nixlore.dev> <473879.patch.0af420290b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473879#discussion_r2755516948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byobu/package.nix b/pkgs/by-name/by/byobu/package.nix
> @@ -69,6 +69,14 @@ stdenv.mkDerivation (finalAttrs: {
>        # scripts points to the filename and byobu matches against this to know
>        # which backend to start with
>        bname="$(basename $file)"
> +
> +      # Don't wrap byobu-launch to fix failing automatic byobu launches
> +      # See: https://github.com/NixOS/nixpkgs/issues/131353
> +      if [ $bname == "byobu-launch" ];
> +      then

```suggestion
      if [ $bname == "byobu-launch" ]; then
```
nit
