From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatchet: init at 0.6.0
Date: Wed, 16 Jul 2025 09:15:44 +0000
Message-ID: <425716.rc2209765623@nixpkgs.nixlore.dev>
In-Reply-To: <425716.patch.5a0333fc63e9@nixpkgs.nixlore.dev>
References: <425716@nixpkgs.nixlore.dev> <425716.patch.5a0333fc63e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425716#discussion_r2209765623
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatchet/package.nix b/pkgs/by-name/ha/hatchet/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  postInstall = "mv $out/bin/main $out/bin/${pname}";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      package = hatchet;
> +      version = "v${version}";

```suggestion
      version = "v${finalAttrs.version}";
```
