From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go-httpbin: init at 2.18.3, nixos/go-httpbin: init module
Date: Wed, 23 Jul 2025 14:11:09 +0000
Message-ID: <427717.rc2225742510@nixpkgs.nixlore.dev>
In-Reply-To: <427717.patch.e1b8c6c49379@nixpkgs.nixlore.dev>
References: <427717@nixpkgs.nixlore.dev> <427717.patch.e1b8c6c49379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427717#discussion_r2225742510
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-httpbin/package.nix b/pkgs/by-name/go/go-httpbin/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    $out/bin/go-httpbin --help &> /dev/null
> +    runHook postInstallCheck
> +  '';
> +
> +  __darwinAllowLocalNetworking = true;

If tests are disabled is this necessary?
