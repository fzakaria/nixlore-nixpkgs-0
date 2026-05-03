From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: provide access to finalPackage via finalAttrs
Date: Sun, 03 May 2026 14:03:04 +0000
Message-ID: <516099.rc3178220756@nixpkgs.nixlore.dev>
In-Reply-To: <516099@nixpkgs.nixlore.dev>
References: <516099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516099#discussion_r3178220756
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkstyle/package.nix b/pkgs/by-name/ch/checkstyle/package.nix
> @@ -39,7 +40,17 @@ maven.buildMavenPackage (finalAttrs: {
> [...]
> +    tests = {
> +      version = testers.testVersion {
> +        package = finalAttrs.finalPackage;
> +        command = ''
> +          checkstyle --version
> +        '';
> +      };
> +    };

While I understand the intent (PoC), I would prefer this package change to **not** be merged since this is better served with `versionCheckHook`.
