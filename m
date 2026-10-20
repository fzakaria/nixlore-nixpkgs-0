From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] far2l: fix update script
Date: Tue, 20 Oct 2026 10:11:31 +0000
Message-ID: <576117.rc4323831466@nixpkgs.nixlore.dev>
In-Reply-To: <576117.rc4320162474@nixpkgs.nixlore.dev>
References: <576117@nixpkgs.nixlore.dev> <576117.rc4320162474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576117#discussion_r4323831466
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -134,7 +134,12 @@ stdenv.mkDerivation (finalAttrs: {
>      done
>    '';
>  
> -  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=master" ]; };
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version=branch=master"
> +      "--version-regex='v_(.*)'"

Thanks, updated regex. Didn't see update script earlier, I'll use it next time.
