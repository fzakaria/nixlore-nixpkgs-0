From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bytefetch: init at 1.0.0
Date: Fri, 04 Sep 2026 13:52:53 +0000
Message-ID: <559673.rc3934669687@nixpkgs.nixlore.dev>
In-Reply-To: <559673.patch.c704f94d3b6f@nixpkgs.nixlore.dev>
References: <559673@nixpkgs.nixlore.dev> <559673.patch.c704f94d3b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559673#discussion_r3934669687
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/bytefetch/package.nix b/pkgs/by-name/by/bytefetch/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm555 bytefetch $out/bin/bytefetch
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests.version = testers.testVersion { package = bytefetch; };

```suggestion
  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
```
Is there a reason this can't use this instead?  This might be better because it executes during the build phase, so it catches errors then.
