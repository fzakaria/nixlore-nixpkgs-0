From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-tui: init at 0.6.0
Date: Sun, 17 Aug 2025 10:22:18 +0000
Message-ID: <434081.rc2280819957@nixpkgs.nixlore.dev>
In-Reply-To: <434081.rc2280618628@nixpkgs.nixlore.dev>
References: <434081@nixpkgs.nixlore.dev> <434081.rc2280618628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434081#discussion_r2280819957
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-tui/package.nix b/pkgs/by-name/ra/radicle-tui/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  propagatedUserEnvPkgs = [ radicle-node ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/rad-tui \
> +      --suffix PATH : ${lib.makeBinPath finalAttrs.propagatedUserEnvPkgs}
> +  '';
> +

I usually prefer the `versionCheckHook` over `testers.testVersion` since the former always gets executed as part of the build, so you can't easily miss a test failure. For `testers.testVersion` you would always have to build a separate derivation, which is easy to forget. I think the main advantage of `testers.testVersion` over `versionCheckHook` is (or soon was?) that it would allow for more complex commands, for example if you need multiple arguments, set environment variables (which the `versionCheckHook` now supports as well), write something to stdin or chain multiple commands. I think all of this would be solved by #434354 though.
