From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mole-cleaner: init at 1.21.0
Date: Sun, 15 Feb 2026 06:58:12 +0000
Message-ID: <480523.rc2808664707@nixpkgs.nixlore.dev>
In-Reply-To: <480523.patch.2783179290cf@nixpkgs.nixlore.dev>
References: <480523@nixpkgs.nixlore.dev> <480523.patch.2783179290cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480523#discussion_r2808664707
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mole-cleaner/package.nix b/pkgs/by-name/mo/mole-cleaner/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    changelog = "https://github.com/tw93/Mole/releases/tag/V${version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.djedlajn ];
> +    platforms = [
> +      "aarch64-darwin"
> +      "x86_64-darwin"
> +    ];
> +    mainProgram = "mole";

As per README the main program should be `mo` instead of `mole`: https://github.com/tw93/Mole#:~:text=%23%20Interactive%20menu-,mo%20clean,-%23%20Deep%20cleanup

```suggestion
    ln -s $out/libexec/mole/mole $out/bin/mo

    runHook postInstall
  '';

  nativeInstallCheckInputs = [
    versionCheckHook
    writableTmpDirAsHomeHook
  ];
  doInstallCheck = true;
  versionCheckKeepEnvironment = [ "HOME" ];
  versionCheckProgramArg = "--version";

  meta = {
    description = "CLI tool for cleaning and optimizing macOS";
    homepage = "https://github.com/tw93/Mole";
    changelog = "https://github.com/tw93/Mole/releases/tag/V${version}";
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.djedlajn ];
    platforms = [
      "aarch64-darwin"
      "x86_64-darwin"
    ];
    mainProgram = "mo";
```
