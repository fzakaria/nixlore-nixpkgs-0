From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immichframe: refactor into one derivation, 1.0.33.0 -> 1.0.35.0
Date: Fri, 10 Jul 2026 09:03:07 +0000
Message-ID: <540204.rc3557681511@nixpkgs.nixlore.dev>
In-Reply-To: <540204.patch.651e439f9d9e@nixpkgs.nixlore.dev>
References: <540204@nixpkgs.nixlore.dev> <540204.patch.651e439f9d9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540204#discussion_r3557681511
X-GitHub-Login: numinit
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

I think we can drop the trailing /wwwroot here, it expects to find itself in lib/immichframe. Tests work (with some minor changes I'm about to PR, including some systemd hardening) with just /lib/immichframe here in #540256
