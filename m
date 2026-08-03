From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisrs: init at 0.1.23
Date: Mon, 03 Aug 2026 20:57:56 +0000
Message-ID: <545837.rc3707629344@nixpkgs.nixlore.dev>
In-Reply-To: <545837.rc3707090709@nixpkgs.nixlore.dev>
References: <545837@nixpkgs.nixlore.dev> <545837.rc3707090709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545837#discussion_r3707629344
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisrs/package.nix b/pkgs/by-name/wh/whisrs/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  postInstall = ''
> +    installManPage contrib/whisrs.1 contrib/whisrsd.1
> +    install -Dm644 contrib/whisrs.service -t $out/lib/systemd/user
> +  '';
> +
> +  versionCheckProgram = "${placeholder "out"}/bin/whisrsd";
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;

Not for `buildRustPackage` — `doInstallCheck` defaults to `config.doCheckByDefault or false` ([`make-derivation.nix#L188`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L188), [`#L429`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L429)). It's on by default only for `buildPythonPackage`/`buildPythonApplication`, as noted in [the `versionCheckHook` docs](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook), whose example carries the same line. Without it `installCheckPhase` returns early and the hook is silently skipped.
