From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunsetr: 0.7.1 -> 0.8.0
Date: Mon, 01 Sep 2025 21:36:37 +0000
Message-ID: <439320.rc2314589159@nixpkgs.nixlore.dev>
In-Reply-To: <439320.patch.e6a56d5ceb11@nixpkgs.nixlore.dev>
References: <439320@nixpkgs.nixlore.dev> <439320.patch.e6a56d5ceb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439320#discussion_r2314589159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunsetr/package.nix b/pkgs/by-name/su/sunsetr/package.nix
> @@ -6,21 +6,25 @@
> [...]
> +  cargoHash = "sha256-+2WGa5odKh7uqY/u5jOJVYGeBQ2j38mt4ODNjZDF3qc=";
>  
>    checkFlags = [
>      "--skip=config::tests::test_geo_toml_exists_before_config_creation"
>    ];
>  
> +  postInstall = ''
> +    install -Dm755 $src/system-sleep/sunsetr-resume.sh $out/lib/systemd/system-sleep/sunsetr-resume

```suggestion
    install -Dm755 system-sleep/sunsetr-resume.sh $out/lib/systemd/system-sleep/sunsetr-resume
```
Otherwise patches do not apply
