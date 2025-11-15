From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan3: optionally expose botan-test and test vectors
Date: Sat, 15 Nov 2025 13:22:41 +0000
Message-ID: <460893.rc2529885378@nixpkgs.nixlore.dev>
In-Reply-To: <460893.rc2529882655@nixpkgs.nixlore.dev>
References: <460893@nixpkgs.nixlore.dev> <460893.rc2529882655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460893#discussion_r2529885378
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/botan3/package.nix b/pkgs/by-name/bo/botan3/package.nix
> @@ -21,6 +21,9 @@
>    # useful, but have to disable tests for now, as /dev/tpmrm0 is not accessible
>    withTpm2 ? false,
>    policy ? null,
> +  # create additional "selftests" output and put botan-test binary together with
> +  # test vectors there. Useful to perform initial botan self-tests before using it
> +  exposeSelftests ? true,

It looks like 40MiB extra for a 20MiB-normally package, maybe better to keep it off by default?
