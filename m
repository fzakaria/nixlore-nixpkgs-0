From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.miniflux: init at 1.1.4
Date: Fri, 12 Dec 2025 17:03:59 +0000
Message-ID: <470195.rc2614967924@nixpkgs.nixlore.dev>
In-Reply-To: <470195.patch.6400d8451130@nixpkgs.nixlore.dev>
References: <470195@nixpkgs.nixlore.dev> <470195.patch.6400d8451130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470195#discussion_r2614967924
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miniflux/default.nix b/pkgs/development/python-modules/miniflux/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  dependencies = [ requests ];
> +  meta = {
> +    description = "Miniflux Python API Client";
> +    homepage = "https://github.com/miniflux/python-client";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ wariuccio ];
> +  };
> +}

```suggestion
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  requests,
  pytestCheckHook,
}:

buildPythonPackage rec {
  pname = "miniflux";
  version = "1.1.4";
  pyproject = true;
  
  src = fetchFromGitHub {
    owner = "miniflux";
    repo = "python-client";
    tag = version;
    hash = "";
  };

  build-system = [ setuptools ];
  
  dependencies = [ requests ];
  
  pythonImportsCheck = [ "miniflux" ];
  
  nativeCheckInputs = [ pytestCheckHook ];
  
  meta = {
    description = "Miniflux Python API Client";
    homepage = "https://github.com/miniflux/python-client";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ wariuccio ];
  };
}
```

nice work. just needs to be formatted a bit + fetch from github/source directly instead of pypi. 

also enable pytest checks/tests.
