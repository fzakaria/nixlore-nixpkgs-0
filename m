From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skggm: init at 0.2.8-unstable-2025-06-14
Date: Wed, 12 Aug 2026 15:48:52 +0000
Message-ID: <543845.rc3768006465@nixpkgs.nixlore.dev>
In-Reply-To: <543845.rc3767807882@nixpkgs.nixlore.dev>
References: <543845@nixpkgs.nixlore.dev> <543845.rc3767807882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543845#discussion_r3768006465
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skggm/default.nix b/pkgs/development/python-modules/skggm/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +  # Several upstream test modules are incompatible with modern scikit-learn
> +  # (>=1.8) and fail at import/collection time. In particular they still do
> +  # `from sklearn.utils._testing import assert_raises`, which was removed
> +  # upstream. skggm has not been updated for this, so the affected
> +  # test files are disabled
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook

I think you meant `flaky` here, not `flaky-test`. I made the suggested change, but I don't fully understand why it's necessary since I can't reproduce the error locally. Does it have something to do with the GitHub Actions configuration?
