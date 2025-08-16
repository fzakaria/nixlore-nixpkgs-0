From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo-manager: init at 0.1.1
Date: Sat, 16 Aug 2025 12:30:55 +0000
Message-ID: <433895.rc2280405708@nixpkgs.nixlore.dev>
In-Reply-To: <433895.patch.ffb190df0e0c@nixpkgs.nixlore.dev>
References: <433895@nixpkgs.nixlore.dev> <433895.patch.ffb190df0e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433895#discussion_r2280405708
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo-manager/package.nix b/pkgs/by-name/e-/e-imzo-manager/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    polkit
> +  ];
> +
> +  propagatedUserEnvPkgs = [ polkit ];
> +
> +  postInstall = ''
> +    gappsWrapperArgs+=(
> +      --prefix PATH : ${lib.makeBinPath finalAttrs.propagatedUserEnvPkgs}

```suggestion
      --suffix PATH : ${lib.makeBinPath finalAttrs.propagatedUserEnvPkgs}
```

Just learned this today...  This makes it easier for the user to use a custom version of `polkit` and only use the one provided here as a fallback.
