From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: Disable borked test on ppc64
Date: Thu, 09 Oct 2025 23:00:03 +0000
Message-ID: <450059.rc2418127430@nixpkgs.nixlore.dev>
In-Reply-To: <450059.rc2415010030@nixpkgs.nixlore.dev>
References: <450059@nixpkgs.nixlore.dev> <450059.rc2415010030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450059#discussion_r2418127430
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -159,6 +164,17 @@ buildPythonPackage rec {
> [...]
> +    # Arrays are not almost equal to 6 decimals
> +    #
> +    # Mismatched elements: 1 / 1 (100%)
> +    # Max absolute difference among violations: 1.52015924
> +    # Max relative difference among violations: 1.52015924
> +    #  ACTUAL: array([2.520159], dtype=float32)
> +    #  DESIRED: array(1)
> +    "test_sq_cases"

I too think that issue is the most relevant. If you'd be able to post there a comment with the failure log and link in Nixpkgs to your comment it'd be great.
