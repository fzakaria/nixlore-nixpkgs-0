From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Sun, 05 Apr 2026 17:00:20 +0000
Message-ID: <501051.rc3037098399@nixpkgs.nixlore.dev>
In-Reply-To: <501051.patch.4721e7ea1b5f@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.patch.4721e7ea1b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3037098399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-select2/default.nix b/pkgs/development/python-modules/django-select2/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = version;
> +    hash = "sha256-bY5pURtJD3gplFqIknAMEDpjtdQN25hLEaqBf+Wme7Q=";
> +  };
> +in
> +buildPythonPackage {
> +  inherit pname version src;
> +  pyproject = true;
> +  build-system = [ flit-scm ];

```suggestion
buildPythonPackage rec {
  pname = "django-select2";
  version = "8.4.8";
  pyproject = true;
  
  src = fetchFromGitHub {
    owner = "codingjoe";
    repo = "django-select2";
    tag = version;
    hash = "sha256-bY5pURtJD3gplFqIknAMEDpjtdQN25hLEaqBf+Wme7Q=";
  };
  
  build-system = [ flit-scm ];
```
