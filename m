From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-datasets: fetch patch to fix pillow 12 compat
Date: Fri, 21 Nov 2025 04:34:47 +0000
Message-ID: <463025.rc2548505639@nixpkgs.nixlore.dev>
In-Reply-To: <463025.rc2541304405@nixpkgs.nixlore.dev>
References: <463025@nixpkgs.nixlore.dev> <463025.rc2541304405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463025#discussion_r2548505639
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-datasets/default.nix b/pkgs/development/python-modules/tensorflow-datasets/default.nix
> @@ -143,6 +143,16 @@ buildPythonPackage rec {
>      # RuntimeError: Unable to pickle fn CallableWrapperDoFn...: maximum recursion depth exceeded
>      # https://github.com/tensorflow/datasets/issues/11055
>      "test_download_and_prepare_as_dataset"
> +
> +    # TypeError: Cannot handle this data type: (1, 1, 4), <u2

Looks like we should vendor the patch instead
