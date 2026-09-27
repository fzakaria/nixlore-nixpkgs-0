From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.9.1 -> 2.10.0
Date: Sun, 27 Sep 2026 17:38:50 +0000
Message-ID: <566932.rc4116302905@nixpkgs.nixlore.dev>
In-Reply-To: <566932.patch.0d2e39cbaf94@nixpkgs.nixlore.dev>
References: <566932@nixpkgs.nixlore.dev> <566932.patch.0d2e39cbaf94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566932#discussion_r4116302905
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -16,37 +17,45 @@
> [...]
>  
> -  # https://github.com/lklynet/aurral/pull/873
>    postPatch = ''
> -    # Keep automatic ports above Fetch's highest blocked port (10080).
> -    substituteInPlace .tests/helpers/backendTestHarness.js \
> -      --replace-fail '4100 + Math.floor(Math.random() * 1000)' \
> -      '11000 + Math.floor(Math.random() * 1000)'
> +    substituteInPlace backend/services/trackMatching/beetsClient.js \

Can you please report a bug for this in upstream? We should at least make them aware their approach makes our lives hard; ideally they should not enforce the exact version like they do. Once this is reported, you can link to the bug report here in a comment.
