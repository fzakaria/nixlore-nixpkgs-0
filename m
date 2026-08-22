From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotmatch: init at 0.2.2
Date: Sat, 22 Aug 2026 19:24:05 +0000
Message-ID: <555413.rc3836823558@nixpkgs.nixlore.dev>
In-Reply-To: <555413.patch.eb186d30bd2d@nixpkgs.nixlore.dev>
References: <555413@nixpkgs.nixlore.dev> <555413.patch.eb186d30bd2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555413#discussion_r3836823558
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dotmatch/package.nix b/pkgs/by-name/do/dotmatch/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    test "$($out/bin/dotmatch --version)" = "dotmatch ${finalAttrs.version}"
> +    test "$($out/bin/dotmatch dist ACGT AGGT)" = 1
> +    runHook postInstallCheck
> +  '';

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
  postInstallCheck = ''
    test "$($out/bin/dotmatch dist ACGT AGGT)" = 1
  '';
```
We have a hook just for this!  You can include your other test as part of `postInstallCheck`.
