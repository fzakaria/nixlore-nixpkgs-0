From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscar: add passthru.updateScript
Date: Mon, 04 Aug 2025 11:21:42 +0000
Message-ID: <430817.rc2251187437@nixpkgs.nixlore.dev>
In-Reply-To: <430817.patch.135174108c49@nixpkgs.nixlore.dev>
References: <430817@nixpkgs.nixlore.dev> <430817.patch.135174108c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430817#discussion_r2251187437
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscar/package.nix b/pkgs/by-name/os/oscar/package.nix
> @@ -50,6 +51,8 @@ stdenv.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = nix-update-script { };

If adding `nix-update-script`, I recommend to ignore pre-release versions for this package. 
Upstream repository has many beta and rc tags.
https://gitlab.com/CrimsonNape/OSCAR-code/-/tags

```console
> git tag --sort=-committerdate | head -n 10
v1.6.0
v1.6.0-beta-1
1.5.2
v1.5.2-beta-2
v1.5.2-beta-1
v1.5.1
v1.5.0
v1.5.0-rc-2
v1.5.0-rc-1
v1.4.0
```

For example.  (I'm not sure for the 1.5.2, it seems missing prefix in the tag)

```suggestion
  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version-regex"
      "^v([0-9.]+)$"
    ];
  };
```
