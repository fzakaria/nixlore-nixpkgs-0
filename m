From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immichframe: refactor into one derivation, 1.0.33.0 -> 1.0.35.0
Date: Fri, 10 Jul 2026 09:36:44 +0000
Message-ID: <540204.rc3557884121@nixpkgs.nixlore.dev>
In-Reply-To: <540204.rc3557681511@nixpkgs.nixlore.dev>
References: <540204@nixpkgs.nixlore.dev> <540204.rc3557681511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540204#discussion_r3557884121
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immichframe/package.nix b/pkgs/by-name/im/immichframe/package.nix
> @@ -1,78 +1,68 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    cp -r ${finalAttrs.npmRoot}/build/* $out/lib/immichframe/wwwroot
>    '';
>  
> +  makeWrapperArgs = [
> +    "--chdir ${placeholder "out"}/lib/immichframe/wwwroot"

The reason I kept it was that it's done this way in upstream's Dockerfile: https://github.com/immichFrame/ImmichFrame/blob/bdc6094938cb3b9a4872b5d49ff4cac08100dd17/Dockerfile#L49
