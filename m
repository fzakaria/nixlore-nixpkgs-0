From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: fix linux-sandbox
Date: Tue, 25 Nov 2025 13:13:43 +0000
Message-ID: <461754.rc2559947821@nixpkgs.nixlore.dev>
In-Reply-To: <461754.patch.f49c090e9995@nixpkgs.nixlore.dev>
References: <461754@nixpkgs.nixlore.dev> <461754.patch.f49c090e9995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461754#discussion_r2559947821
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -206,6 +206,11 @@ stdenv.mkDerivation rec {
>        usrBinEnv = "${coreutils}/bin/env";
>      })
>  
> +    # Bazel tries to run "/bin/true" to test if linux-sandbox works.
> +    (replaceVars ./patches/linux_sandbox.patch {
> +        binTrue = "${coreutils}/bin/true";

```suggestion
      binTrue = "${coreutils}/bin/true";
```
from fmt check
