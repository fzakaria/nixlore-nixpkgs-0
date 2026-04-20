From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add shadow and shadowtools (local discrete-event network simulator)
Date: Mon, 20 Apr 2026 18:16:29 +0000
Message-ID: <511525.rc3112753097@nixpkgs.nixlore.dev>
In-Reply-To: <511525.patch.b6a68b2ae40a@nixpkgs.nixlore.dev>
References: <511525@nixpkgs.nixlore.dev> <511525.patch.b6a68b2ae40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511525#discussion_r3112753097
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow-network-simulator/package.nix b/pkgs/by-name/sh/shadow-network-simulator/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  doCheck = false;
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    $out/bin/shadow --version >/dev/null
> +    runHook postInstallCheck
> +  '';

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
```

This does the same thing, and we get the benefit that it makes sure that `version` is passed correctly and e.g. the `src` hash isn't outdated.
