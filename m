From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.44.21 -> 1.46.1
Date: Sun, 29 Nov 2026 06:59:18 +0000
Message-ID: <576559.rc4730406098@nixpkgs.nixlore.dev>
In-Reply-To: <576559.patch.8773b848e345@nixpkgs.nixlore.dev>
References: <576559@nixpkgs.nixlore.dev> <576559.patch.8773b848e345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576559#discussion_r4730406098
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
> @@ -2,92 +2,85 @@
> [...]
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    $out/bin/aws --version | grep "${finalAttrs.version}"
> +
> +    runHook postInstallCheck
> +  '';
> +

```suggestion
```

This installCheckPhase is not needed anymore (duplicate) with the versionCheckHook.
