From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uplift: init at 2.26.0
Date: Thu, 07 Aug 2025 02:16:21 +0000
Message-ID: <431097.rc2258710296@nixpkgs.nixlore.dev>
In-Reply-To: <431097.rc2255545188@nixpkgs.nixlore.dev>
References: <431097@nixpkgs.nixlore.dev> <431097.rc2255545188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431097#discussion_r2258710296
X-GitHub-Login: Sigmanificient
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

To a broader extend, we tend to avoid relying on dynamic string when referring to, for instance, a program of the derivation. If you search for instance of `$out/bin/${meta.mainProgram}` you'll see that this is a pattern that isn't used much (17 entries), and i tend to think keep consistency is important in nixpkgs
