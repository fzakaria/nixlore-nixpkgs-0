From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uplift: init at 2.26.0
Date: Thu, 07 Aug 2025 02:06:06 +0000
Message-ID: <431097.rc2258699999@nixpkgs.nixlore.dev>
In-Reply-To: <431097.rc2255545188@nixpkgs.nixlore.dev>
References: <431097@nixpkgs.nixlore.dev> <431097.rc2255545188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431097#discussion_r2258699999
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/uplift/package.nix b/pkgs/by-name/up/uplift/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  doCheck = false;
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = with finalAttrs; ''
> +    runHook preInstallCheck
> +
> +    $out/bin/${meta.mainProgram} version | grep ${version}

The issue is regarding the use of `pname`, and I don't think it affects much in this case, since we are testing the version of the `mainProgram` executable and if in the future, the name of the executable changes, it would fail to build anyway.
