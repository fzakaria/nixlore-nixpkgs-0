From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {python3Package,}padne: init at 0.3
Date: Thu, 06 Aug 2026 08:12:21 +0000
Message-ID: <549111.rc3727057943@nixpkgs.nixlore.dev>
In-Reply-To: <549111.patch.824985e03b20@nixpkgs.nixlore.dev>
References: <549111@nixpkgs.nixlore.dev> <549111.patch.824985e03b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549111#discussion_r3727057943
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/padne/default.nix b/pkgs/development/python-modules/padne/default.nix
> @@ -0,0 +1,154 @@
> [...]
> +
> +  disabledTests = lib.optionals stdenv.hostPlatform.isAarch64 [
> +    # AssertionError: Center distance 4.8999999999999995 not ~5.0
> +    "test_basic_rectangle_distance_map"
> +  ];
> +
> +  passthru = {
> +    pygerber = pygerber.overrideAttrs {

Would you mind to add some comment about the reason why overriden version of `pygerber` is needed ?

Also, why did you choose to add `pygerber` in `passthru` instead of using `let` binding on the top of the file. Is it used somewhere else ?
