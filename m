From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fava-dashboards: init at 0.0.0.dev20250929
Date: Thu, 14 Aug 2025 06:33:43 +0000
Message-ID: <432770.rc2275617303@nixpkgs.nixlore.dev>
In-Reply-To: <432770.patch.5c4d97ee49ef@nixpkgs.nixlore.dev>
References: <432770@nixpkgs.nixlore.dev> <432770.patch.5c4d97ee49ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432770#discussion_r2275617303
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava-dashboards/default.nix b/pkgs/development/python-modules/fava-dashboards/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +    meta = with lib; {
> +      homepage = "https://github.com/andreasgerstmayr/fava-dashboards";
> +      description = "Custom Dashboards for Beancount in Fava";
> +      license = licenses.mit;
> +      maintainers = with maintainers; [ seberm ];
> +    };
> +  }

```suggestion
buildPythonPackage {
  pname = "fava-dashboards";
  version = "0-unstable-2025-08-11";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "andreasgerstmayr";
    repo = "fava-dashboards";
    rev = "f40c91c59bdaba1cb9646d7dc21d09885fe088fe";
    sha256 = "sha256-btflbN+dr0GWSIHI6WmghthKZLPOQpbAQDM9ZyXDeso=";
  };

  propagatedBuildInputs = [
    fava
    pyyaml
    beanquery
  ];

  nativeBuildInputs = [
    hatch-vcs
    hatchling
  ];

  doCheck = false;

  pythonImportsCheck = [ "fava_dashboards" ];

  meta = {
    homepage = "https://github.com/andreasgerstmayr/fava-dashboards";
    description = "Custom Dashboards for Beancount in Fava";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ seberm ];
  };
}
```

`nixfmt` and cleanup
