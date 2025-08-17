From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-tui: init at 0.6.0
Date: Sun, 17 Aug 2025 09:25:21 +0000
Message-ID: <434081.rc2280800887@nixpkgs.nixlore.dev>
In-Reply-To: <434081.rc2280618628@nixpkgs.nixlore.dev>
References: <434081@nixpkgs.nixlore.dev> <434081.rc2280618628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434081#discussion_r2280800887
X-GitHub-Login: yzhou216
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

> > > @Defelo Do you have any idea of why `versionCheckProgramArg = "--no-forward --version";` isn't working?
> > 
> > 
> > Yeah, forgot about that, I think you can only pass one argument using `versionCheckProgramArg`. You could write a custom `installCheckPhase` though, or you could use `testers.testVersion` in `passthru.tests`.
> 
> @yzhou216 see #434354 for a potential solution

Is `passthru.tests.version` preferred over `versionCheckHook`?  I always wonder why we have two of the samething.
