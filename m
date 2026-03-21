From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-cli: 0.0.34 -> 0.0.36
Date: Sat, 21 Mar 2026 13:03:46 +0000
Message-ID: <501828.rc2969563959@nixpkgs.nixlore.dev>
In-Reply-To: <501828.patch.5a5e5aa877b2@nixpkgs.nixlore.dev>
References: <501828@nixpkgs.nixlore.dev> <501828.patch.5a5e5aa877b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501828#discussion_r2969563959
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-cli/package.nix b/pkgs/by-name/fi/filen-cli/package.nix
> @@ -1,83 +1,140 @@
> [...]
> +    EOF
> +    chmod +x filen-version
> +    versionCheckProgram="$(pwd)/filen-version"
> +  '';
> 
> -  # Writes $HOME/Library/Application Support on darwin
> +  # Writes /var/empty/Library on darwin
>    doInstallCheck = !stdenv.hostPlatform.isDarwin;

```suggestion
  nativeInstallCheckInputs = [
    versionCheckHook
    writableTmpDirAsHomeHook
  ];
  versionCheckKeepEnvironment = [ "HOME" ];
  preVersionCheck = ''
    cat > filen-version << EOF
    #!/bin/sh
    exec $out/bin/filen --skip-update "\$@"
    EOF
    chmod +x filen-version
    versionCheckProgram="$(pwd)/filen-version"
  '';
  doInstallCheck = true;
```
Before the suggested change, versionCheckHook fails even on x86_64-linux when run in https://github.com/Defelo/nixpkgs-review-gha with the following error:
```
filen-cli> Did not find version 0.0.36 in the output of the command /build/source/filen-version --help
filen-cli> 90 |     if (!configPath || configPath.length === 0) {
filen-cli> 91 |         throw new Error("Could not find homedir path.");
filen-cli> 92 |     }
filen-cli> 93 |     configPath = path_1.default.join(configPath, "@filen", "webdav");
filen-cli> 94 |     if (!fs_extra_1.default.existsSync(configPath)) {
filen-cli> 95 |         fs_extra_1.default.mkdirSync(configPath, {
filen-cli>                                 ^
filen-cli> EACCES: permission denied, mkdir '/"'
```
