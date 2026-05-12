From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-jsonform: init at 2.23.2
Date: Tue, 12 May 2026 00:01:41 +0000
Message-ID: <516091.rc3222871657@nixpkgs.nixlore.dev>
In-Reply-To: <516091@nixpkgs.nixlore.dev>
References: <516091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516091#discussion_r3222871657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dj/django-jsonform/package.nix b/pkgs/by-name/dj/django-jsonform/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "bhch";
> +    repo = "django-jsonform";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-OyVaaMldvAPqyML7eWMk8FtML5ssPtaDWGlqqx9fSkM==";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [ django ];
> +  pythonImportsCheck = [ "django_jsonform" ];

```suggestion
  pyproject = true;
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "bhch";
    repo = "django-jsonform";
    tag = "v${finalAttrs.version}";
    hash = "sha256-OyVaaMldvAPqyML7eWMk8FtML5ssPtaDWGlqqx9fSkM==";
  };

  build-system = with python3.pkgs; [ setuptools ];

  dependencies = with python3.pkgs; [ django ];

  pythonImportsCheck = [ "django_jsonform" ];
```
