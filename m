From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.9.1 -> 2.10.0
Date: Sat, 03 Oct 2026 01:12:59 +0000
Message-ID: <566932.rc4171061374@nixpkgs.nixlore.dev>
In-Reply-To: <566932.rc4116300324@nixpkgs.nixlore.dev>
References: <566932@nixpkgs.nixlore.dev> <566932.rc4116300324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566932#discussion_r4171061374
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -16,37 +17,45 @@
> [...]
> -      '11000 + Math.floor(Math.random() * 1000)'
> +    substituteInPlace backend/services/trackMatching/beetsClient.js \
> +      --replace-fail 'const PINNED_BEETS_VERSION = "2.14.0";' \
> +      'const PINNED_BEETS_VERSION = "${python3.pkgs.beets.version}";'
> +    substituteInPlace .tests/track-matching/beets-client.test.js \
> +      --replace-fail 'assert.equal(status.error.required, "2.14.0");' \
> +      'assert.equal(status.error.required, "${python3.pkgs.beets.version}");'
> +    substituteInPlace .tests/honker/background-worker-recovery.test.js \

As I understand, this was addressed in https://github.com/lklynet/aurral/commit/bbaf5e9bb2d968287576e194ab4802c547dbfffc if so please `fetchpatch` it instead.
