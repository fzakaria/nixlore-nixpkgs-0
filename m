From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vidstab: migrate to pyproject
Date: Mon, 15 Jun 2026 05:40:25 +0000
Message-ID: <524162.rc3411244131@nixpkgs.nixlore.dev>
In-Reply-To: <524162.rc3410383876@nixpkgs.nixlore.dev>
References: <524162@nixpkgs.nixlore.dev> <524162.rc3410383876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524162#discussion_r3411244131
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vidstab/default.nix b/pkgs/development/python-modules/vidstab/default.nix
> @@ -7,19 +7,22 @@
> [...]
>  
> -  propagatedBuildInputs = [
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
>      numpy
>      pandas
>      imutils

Took a look upstream, last update was 5 years ago
There's a bunch of annoying test failures
```
FAILED tests/test_frame.py::test_cvt_color - AttributeError: np.alltrue was removed in the NumPy 2.0 release. Use np....
FAILED tests/test_vidstab_utils.py::test_estimate_partial_transform - AttributeError: partially initialized module 'cv2' from '/nix/store/dy8phm1...
```
I'd be in favor of dropping the package, since it has no dependencies, isn't maintained and is outdated
