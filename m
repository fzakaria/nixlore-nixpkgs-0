From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Sat, 06 Dec 2025 16:23:39 +0000
Message-ID: <461391.rc2595091939@nixpkgs.nixlore.dev>
In-Reply-To: <461391.rc2591099473@nixpkgs.nixlore.dev>
References: <461391@nixpkgs.nixlore.dev> <461391.rc2591099473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391#discussion_r2595091939
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
> @@ -26,12 +28,45 @@ buildPythonPackage rec {
> [...]
> +
>    postPatch = ''
>      substituteInPlace setup.py \
>        --replace "'pytest-runner'," ""
> +
> +    # Ion C building is in _download_ion_c() which will try to remove sources and re-download
> +    substituteInPlace install.py \
> +      --replace-warn "isdir(_CURRENT_ION_C_DIR)" "False"

I opted for warning to ease updates. If this replace no longer effective but still required, we'll get failure later during build.  

Is there a preference toward getting derivation fail more times in response to upstream changes to keep it more clean?
