From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Thu, 10 Sep 2026 16:45:12 +0000
Message-ID: <553381.rc3981428785@nixpkgs.nixlore.dev>
In-Reply-To: <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev> <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#discussion_r3981428785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +
> +  # The wheel ships no usable test suite, so nothing but the version check runs
> +  # here. doCheck has to stay true regardless: buildPythonPackage derives
> +  # doInstallCheck from it, and versionCheckHook only runs in that phase.
> +  doCheck = true;
> +  nativeCheckInputs = [ versionCheckHook ];
> +  # kirocrew writes to the home directory on startup, and the version check runs
> +  # the program with an otherwise empty environment.

```suggestion
  # kirocrew requires to be able to write to the home directory on startup
```
