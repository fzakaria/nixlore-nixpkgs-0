From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: 26.04.6 -> 26.10.0
Date: Thu, 15 Oct 2026 10:23:35 +0000
Message-ID: <574322.rc4281813630@nixpkgs.nixlore.dev>
In-Reply-To: <574322.r5531631216@nixpkgs.nixlore.dev>
References: <574322@nixpkgs.nixlore.dev> <574322.r5531631216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574322#discussion_r4281813630
X-GitHub-Login: mulatta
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

The existing comment only covers `-Duser.home`, the three new flags have no explanation
Can you explain this?
