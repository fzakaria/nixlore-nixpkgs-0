From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emgucv: init at 4.13.0, uvtools: init at 7.0.3
Date: Mon, 12 Oct 2026 22:45:34 +0000
Message-ID: <565611.rc4252997015@nixpkgs.nixlore.dev>
In-Reply-To: <565611.patch.d7f605a5aea0@nixpkgs.nixlore.dev>
References: <565611@nixpkgs.nixlore.dev> <565611.patch.d7f605a5aea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565611#discussion_r4252997015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emgucv/package.nix b/pkgs/by-name/em/emgucv/package.nix
> @@ -0,0 +1,246 @@
> [...]
> +    # Don't let the build look at which distribution the host runs. It probes
> +    # /etc/os-release, lsb_release and uname, and on Ubuntu or RHEL hosts that
> +    # turns the missing .NET SDK into a hard error and moves the output
> +    # directory, so the result would depend on the builder rather than the
> +    # inputs.
> +    substituteInPlace cmake/modules/CheckPlatform.cmake \
> +      --replace-fail "IF (UNIX AND NOT APPLE)" \
> +        "IF (FALSE) # Nixpkgs: the result must not depend on the build machine"

```suggestion
      --replace-fail "IF (UNIX AND NOT APPLE)" "IF (FALSE)"
```
