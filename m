From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frizbee: init at 0.1.10
Date: Thu, 23 Apr 2026 23:25:49 +0000
Message-ID: <501834.rc3134521555@nixpkgs.nixlore.dev>
In-Reply-To: <501834.patch.b6932033eee0@nixpkgs.nixlore.dev>
References: <501834@nixpkgs.nixlore.dev> <501834.patch.b6932033eee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501834#discussion_r3134521555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frizbee/package.nix b/pkgs/by-name/fr/frizbee/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  vendorHash = "sha256-XJJ9375jJ0lN0VRO2c9QoG+1jkBmzKZG+T1DIHaLaq0=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  env.CGO_ENABLED = 0;
> +
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
