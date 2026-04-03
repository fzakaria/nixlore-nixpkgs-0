From: "tdortman" <tdortman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nsight_compute: include necessary files
Date: Fri, 03 Apr 2026 02:10:13 +0000
Message-ID: <504109.rc3031122100@nixpkgs.nixlore.dev>
In-Reply-To: <504109.rc3025070890@nixpkgs.nixlore.dev>
References: <504109@nixpkgs.nixlore.dev> <504109.rc3025070890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504109#discussion_r3031122100
X-GitHub-Login: tdortman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/nsight_compute.nix b/pkgs/development/cuda-modules/packages/nsight_compute.nix
> @@ -87,18 +87,19 @@ buildRedist (
>      postInstall = ''
>        moveToOutput 'ncu' "''${!outputBin}/bin"
>        moveToOutput 'ncu-ui' "''${!outputBin}/bin"
> -      moveToOutput 'host/${archDir}' "''${!outputBin}/bin"
> -      moveToOutput 'target/${archDir}' "''${!outputBin}/bin"
> +      moveToOutput 'host' "''${!outputBin}/bin"
> +      moveToOutput 'target' "''${!outputBin}/bin"
> +      moveToOutput 'sections' "''${!outputBin}/bin"

It was kind of just wrong yeah, since it would throw away the x86 target directory which is needed for profiling on x64 systems (maybe this is a somewhat recent thing, I didn't check every version but the issue was for 25.05 so it's certainly been a while). And since the gui allows you to profile via ssh I'd say keeping the aarch64 target probably makes sense too, even on x64 builds.

Technically symlinking x86 to x64 works too but I figured just using what nvidia already provides is safer. Of course specifying which exact ones to keep for what arch would work too but who knows what nvidia is up to.

The only thing that changed in the newer releases as far as I can tell is that they got rid of the extra directory level that we already remove for the older ones.
