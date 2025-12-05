From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Fri, 05 Dec 2025 01:23:08 +0000
Message-ID: <461391.rc2591099621@nixpkgs.nixlore.dev>
In-Reply-To: <461391.patch.a76d0f23d837@nixpkgs.nixlore.dev>
References: <461391@nixpkgs.nixlore.dev> <461391.patch.a76d0f23d837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391#discussion_r2591099621
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
> @@ -26,12 +28,45 @@ buildPythonPackage rec {
> [...]
>      substituteInPlace setup.py \
>        --replace "'pytest-runner'," ""
> +
> +    # Ion C building is in _download_ion_c() which will try to remove sources and re-download
> +    substituteInPlace install.py \
> +      --replace-warn "isdir(_CURRENT_ION_C_DIR)" "False"
> +    substituteInPlace install.py \
> +      --replace-warn "check_call(['git'" "check_call(['true'"

```suggestion
      --replace-fail "check_call(['git'" "check_call(['true'"
```
