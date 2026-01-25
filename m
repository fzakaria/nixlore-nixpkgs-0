From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud-upload-image: init at 1.3.0
Date: Sun, 25 Jan 2026 01:47:53 +0000
Message-ID: <482716.rc2724767765@nixpkgs.nixlore.dev>
In-Reply-To: <482716.patch.db7973845541@nixpkgs.nixlore.dev>
References: <482716@nixpkgs.nixlore.dev> <482716.patch.db7973845541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482716#discussion_r2724767765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hcloud-upload-image/package.nix b/pkgs/by-name/hc/hcloud-upload-image/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "-X main.version=${version}"
> +  ];
> +
> +  subPackages = [ "." ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
