From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-iam-language-server: init at 0.0.38
Date: Fri, 19 Jun 2026 11:53:47 +0000
Message-ID: <530479.rc3442290268@nixpkgs.nixlore.dev>
In-Reply-To: <530479.patch.31487329adaa@nixpkgs.nixlore.dev>
References: <530479@nixpkgs.nixlore.dev> <530479.patch.31487329adaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530479#discussion_r3442290268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-iam-language-server/package.nix b/pkgs/by-name/aw/aws-iam-language-server/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-0YWuMyMr7P9aZ3nssMIUjxXeyce2WHaf8UIrYk3ysh4=";
> +  };
> +  npmDepsHash = "sha256-Eb8qNMK4xqySBRqc1lAE60q9jpjoVcHk/yMTy4Z97hE=";
> +  doCheck = true;
> +  checkPhase = ''
> +    npm test
> +  '';

```suggestion
  version = "0.0.34";

  src = fetchFromGitHub {
    owner = "mbarneyjr";
    repo = "aws-iam-language-server";
    tag = "v${finalAttrs.version}";
    sha256 = "sha256-0YWuMyMr7P9aZ3nssMIUjxXeyce2WHaf8UIrYk3ysh4=";
  };

  npmDepsHash = "sha256-Eb8qNMK4xqySBRqc1lAE60q9jpjoVcHk/yMTy4Z97hE=";

  doCheck = true;
  checkPhase = ''
    npm test
  '';
```
