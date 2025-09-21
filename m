From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscar64: init at 1.32.263
Date: Sun, 21 Sep 2025 12:33:09 +0000
Message-ID: <436298.rc2366210410@nixpkgs.nixlore.dev>
In-Reply-To: <436298.patch.dd1d4c2bfada@nixpkgs.nixlore.dev>
References: <436298@nixpkgs.nixlore.dev> <436298.patch.dd1d4c2bfada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436298#discussion_r2366210410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscar64/package.nix b/pkgs/by-name/os/oscar64/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      hash = "sha256-84UBgVuKN7HMdkQfWUXMCfQSNqAe2QQ2yiifEN1JuOU=";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace ./oscar64.1 \
> +      --replace-warn "/usr/local/bin/oscar64" "$out/bin/oscar64" \
> +      --replace-warn "/usr/local/share/oscar64/" "$out/include/oscar64"

```suggestion
      --replace-fail "/usr/local/bin/oscar64" "$out/bin/oscar64" \
      --replace-fail "/usr/local/share/oscar64/" "$out/include/oscar64"
```
