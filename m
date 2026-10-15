From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: 26.04.6 -> 26.10.0
Date: Thu, 15 Oct 2026 12:54:14 +0000
Message-ID: <574322.rc4283192817@nixpkgs.nixlore.dev>
In-Reply-To: <574322.rc4281813630@nixpkgs.nixlore.dev>
References: <574322@nixpkgs.nixlore.dev> <574322.rc4281813630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574322#discussion_r4283192817
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix
> @@ -76,8 +78,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    gradleUpdateTask = "pack";
> -  # The installer attempts to copy a final JAR to $HOME/.nextflow/...
> -  gradleFlags = [ "-Duser.home=\$TMPDIR" ];
> +
> +  gradleFlags = [
> +    # The installer attempts to copy a final JAR to $HOME/.nextflow/...
> +    "-Duser.home=\$TMPDIR"
> +    "-Dfile.encoding=utf-8"

I was able to get the update script and build to work with just one new gradle flag so I removed the others and added a comment for the new one.
