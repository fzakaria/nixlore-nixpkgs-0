From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nh: 4.4.2 -> 4.5.0
Date: Mon, 26 Oct 2026 14:47:16 +0000
Message-ID: <578415.rc4378633877@nixpkgs.nixlore.dev>
In-Reply-To: <578415.patch.b375382a1fa1@nixpkgs.nixlore.dev>
References: <578415@nixpkgs.nixlore.dev> <578415.patch.b375382a1fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578415#discussion_r4378633877
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -1,46 +1,134 @@
> [...]
> -  postBuild = ''
> -    wrapProgram $out/bin/nh \
> -      --prefix PATH : ${lib.makeBinPath runtimeDeps}
> -  '';
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  postInstall =
> +    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (

```suggestion
    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages && installExtras) (
```
