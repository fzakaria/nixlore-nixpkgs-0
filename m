From: "ad-si" <ad-si@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woxi: init at 0.3.0
Date: Fri, 17 Jul 2026 07:47:30 +0000
Message-ID: <542702.rc3601334780@nixpkgs.nixlore.dev>
In-Reply-To: <542702.rc3599034460@nixpkgs.nixlore.dev>
References: <542702@nixpkgs.nixlore.dev> <542702.rc3599034460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542702#discussion_r3601334780
X-GitHub-Login: ad-si
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woxi/package.nix b/pkgs/by-name/wo/woxi/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-PiG3CNa5fNXBxrM0mhFgR+4GBfpa5bSatBOSpSLFU6k=";
> +  };
> +
> +  cargoHash = "sha256-Bn1UcrmBeU0HGFSqGz8X1soE6Arz8VJNcl2uDi3Ef9s=";
> +
> +  # The test suite compares Woxi's output against the proprietary
> +  # `wolframscript` engine, which is unavailable in the sandbox.
> +  doCheck = false;

Thanks for the pointer. I looked at it, but I think `passthru.tests` is more trouble than it's worth here. The suite is not a single check: it runs the full upstream conformance harness (hundreds of unit/snapshot/CLI cases in `tests/`), each of which shells out to `wolframscript` and asserts byte-identical output against the proprietary Wolfram engine. It depends on the excluded `tests/` tree (not shipped in the crate) and an exact Wolfram Engine install, so a `passthru.tests` derivation could never actually run in CI or on Hydra and would only ever be a no-op or perpetually skipped. Anyone wanting to run it is better served by the upstream repo's `make test`. I've kept `doCheck = false` with the explanatory comment.
