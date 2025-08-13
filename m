From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-to-sops: init at 2.0.0
Date: Wed, 13 Aug 2025 02:26:05 +0000
Message-ID: <433178.rc2271920316@nixpkgs.nixlore.dev>
In-Reply-To: <433178.patch.12312b94c439@nixpkgs.nixlore.dev>
References: <433178@nixpkgs.nixlore.dev> <433178.patch.12312b94c439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433178#discussion_r2271920316
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-to-sops/package.nix b/pkgs/by-name/gi/github-to-sops/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  dependencies = [
> +    sops
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'license = {text = "MIT"}' 'license = "MIT"' \
> +      --replace 'classifiers = [

```suggestion
      --replace-fail 'license = {text = "MIT"}' 'license = "MIT"' \
      --replace-fail 'classifiers = [
```

`--replace` is deprecated, use `--replace-fail` and `--replace-quite` instead.
