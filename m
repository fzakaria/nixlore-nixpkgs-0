From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tinygrad: test fixes
Date: Wed, 24 Jun 2026 21:54:41 +0000
Message-ID: <535077.rc3470546109@nixpkgs.nixlore.dev>
In-Reply-To: <535077.rc3470463426@nixpkgs.nixlore.dev>
References: <535077@nixpkgs.nixlore.dev> <535077.rc3470463426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535077#discussion_r3470546109
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -244,6 +246,8 @@ buildPythonPackage (finalAttrs: {
>      "test_transcribe_long"
>      "test_transcribe_long_no_batch"
>      "test_vgg7"
> +    # Downloads very large model every time
> +    "test_xlm_roberta_large"

It's not hard-failing, it appears its being skipped except when using a softer sandbox setting (as in Darwin). I can get it to fail with `sandbox=relaxed` or `sandbox=false` and the wifi disabled.

If I want to get picky, it breaks hermetic builds as we're dependent on an external asset that could change (and thus affect the test).
