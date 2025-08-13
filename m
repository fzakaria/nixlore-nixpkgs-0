From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-to-sops: init at 2.0.0
Date: Wed, 13 Aug 2025 02:23:32 +0000
Message-ID: <433178.rc2271917902@nixpkgs.nixlore.dev>
In-Reply-To: <433178.patch.12312b94c439@nixpkgs.nixlore.dev>
References: <433178@nixpkgs.nixlore.dev> <433178.patch.12312b94c439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433178#discussion_r2271917902
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-to-sops/package.nix b/pkgs/by-name/gi/github-to-sops/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  meta = with lib; {
> +    description = "Tool for managing infrastructure secrets in git repositories using SOPS and GitHub SSH keys";
> +    homepage = "https://github.com/tarasglek/github-to-sops";
> +    license = licenses.mit;
> +    mainProgram = "github-to-sops";
> +    maintainers = with maintainers; [ typedrat ];
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    description = "Tool for managing infrastructure secrets in git repositories using SOPS and GitHub SSH keys";
    homepage = "https://github.com/tarasglek/github-to-sops";
    license = lib.licenses.mit;
    mainProgram = "github-to-sops";
    maintainers = with lib.maintainers; [ typedrat ];
  };
```

Don't use `with lib;`, and also what @dblsaiko mentioned.
