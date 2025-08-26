From: "tomalexander" <tomalexander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amd-debug-tools: init at 0.2.8
Date: Tue, 26 Aug 2025 02:14:56 +0000
Message-ID: <436966.rc2299562622@nixpkgs.nixlore.dev>
In-Reply-To: <436966.rc2299486663@nixpkgs.nixlore.dev>
References: <436966@nixpkgs.nixlore.dev> <436966.rc2299486663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436966#discussion_r2299562622
X-GitHub-Login: tomalexander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amd-debug-tools/default.nix b/pkgs/by-name/am/amd-debug-tools/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  disabled = python3Packages.pythonOlder "3.7";
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail ', "setuptools-git-versioning>=2.0,<3"' ""
> +  '';

Unfortunately no luck:
```
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating src/amd_debug_tools.egg-info
writing src/amd_debug_tools.egg-info/PKG-INFO
writing dependency_links to src/amd_debug_tools.egg-info/dependency_links.txt
writing entry points to src/amd_debug_tools.egg-info/entry_points.txt
writing requirements to src/amd_debug_tools.egg-info/requires.txt
writing top-level names to src/amd_debug_tools.egg-info/top_level.txt
writing manifest file 'src/amd_debug_tools.egg-info/SOURCES.txt'
reading manifest file 'src/amd_debug_tools.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'src/amd_debug_tools.egg-info/SOURCES.txt'

ERROR Missing dependencies:
        setuptools-git-versioning<3,>=2.0
```
Tbh I'm not sure what the issue is since `setuptools-git-versioning` is at version 2.1.0 according to [this search](https://search.nixos.org/packages?channel=25.05&query=setuptools-git-versioning), which would satisfy `setuptools-git-versioning>=2.0,<3` . I ended up grepping for other packages using it and found a lot of them doing the `substituteInPlace` to either remove the dependency entirely or remove the version requirement from it.
