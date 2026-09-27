From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.9.1 -> 2.10.0
Date: Sun, 27 Sep 2026 17:37:52 +0000
Message-ID: <566932.rc4116300324@nixpkgs.nixlore.dev>
In-Reply-To: <566932.patch.0d2e39cbaf94@nixpkgs.nixlore.dev>
References: <566932@nixpkgs.nixlore.dev> <566932.patch.0d2e39cbaf94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566932#discussion_r4116300324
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

Looks like you are trying to fix a test suite bug here? This should go to upstream as a bug report or - ideally - a patch that is merged there. Then we can fetchpatch it here. In the meantime, we can also disable this single test if it bothers us.

We should work with the upstream to fix their suite. The upstream is very receptive to patches. (Perhaps a bit too receptive.)
