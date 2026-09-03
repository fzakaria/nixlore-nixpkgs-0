From: "MoonsilverTV" <MoonsilverTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: 0.23.1 -> 0.23.2
Date: Thu, 03 Sep 2026 18:46:19 +0000
Message-ID: <559512.rc3927632588@nixpkgs.nixlore.dev>
In-Reply-To: <559512.patch.f2546cdc5f4d@nixpkgs.nixlore.dev>
References: <559512@nixpkgs.nixlore.dev> <559512.patch.f2546cdc5f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559512#discussion_r3927632588
X-GitHub-Login: MoonsilverTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -133,36 +112,30 @@ buildPythonPackage (finalAttrs: {
> [...]
> +        --replace-fail \
> +          'return hf_hub_download(repo_id=HF_TEST_REPO, filename=filename, repo_type="dataset")' \
> +          'return os.path.join(DATA_PATH, filename)'
> +    '';
> +
>    pythonImportsCheck = [ "tokenizers" ];
>  
>    disabledTests = [

idea for a future improvement: I believe this could use https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook-using-pytestcheckhook specifically `disabledTestMarks` to skip `@pytest.mark.network` . The upstream repository seems judicial in applying that tag
