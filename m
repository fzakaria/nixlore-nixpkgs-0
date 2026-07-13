From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2.4.3 -> 2.4.5-unstable-2026-06-11, python3Packages.androguard: 4.1.3 -> 4.1.4, gradlew-fdroid: init at 0.0.1-unstable-2026-06-06
Date: Mon, 13 Jul 2026 18:38:12 +0000
Message-ID: <541022.rc3573229492@nixpkgs.nixlore.dev>
In-Reply-To: <541022.patch.d0b67c833074@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev> <541022.patch.d0b67c833074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022#discussion_r3573229492
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradlew-fdroid/package.nix b/pkgs/by-name/gr/gradlew-fdroid/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  build-system = [ python3Packages.hatchling ];
> +
> +  # The test suite downloads and executes Gradle distributions.
> +  doCheck = false;
> +
> +  preFixup = ''
> +    export HOME="$TMPDIR"
> +  '';

```suggestion
  nativeBuildInputs = [
    # needed for importing gradlew
    writableTmpDirAsHomeHook
  ];
```
