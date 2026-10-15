From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: 26.04.6 -> 26.10.0
Date: Thu, 15 Oct 2026 10:22:10 +0000
Message-ID: <574322.rc4281800881@nixpkgs.nixlore.dev>
In-Reply-To: <574322.r5531631216@nixpkgs.nixlore.dev>
References: <574322@nixpkgs.nixlore.dev> <574322.r5531631216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574322#discussion_r4281800881
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix
> @@ -63,6 +62,9 @@ stdenv.mkDerivation (finalAttrs: {
>                  launcher = launcher.replaceFirst(\"/nix/store/.*/bin/bash\", \"/bin/bash\")" \
>        --replace-fail "binding.trace_cmd = getTraceCommand(interpreter)" \
>          "binding.trace_cmd = containerBuilder != null ? getTraceCommand(interpreter).replaceFirst(\"/nix/store/.*/bin/bash\", \"/bin/bash\") : getTraceCommand(interpreter)"
> +
> +    # Also need to prevent foojay from trying to download OpenJDK:

`sed` may fail silently. 
let's use `substituteInPlace --replace-fail`
