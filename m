From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Tue, 25 Aug 2026 00:46:31 +0000
Message-ID: <513864.rc3848651082@nixpkgs.nixlore.dev>
In-Reply-To: <513864.rc3839273398@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev> <513864.rc3839273398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#discussion_r3848651082
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
> @@ -0,0 +1,484 @@
> [...]
> +  gtestHash = sources.gtest.hash;
> +  generateShimHeadersHash = sources.generateShimHeaders.hash;
> +  testFontsRev = sources.testFonts.rev;
> +  testFontsHash = sources.testFonts.hash;
> +  testFontsBundleObject = sources.testFonts.bundle.object;
> +  testFontsBundleHash = sources.testFonts.bundle.hash;
> +  simdutfRev = sources.simdutf.rev;
> +  simdutfHash = sources.simdutf.hash;

Maybe it's just me but github shows a nonsensical no-op "diff" for me above. Anyway, I think I now understand what you meant: fold these from `let` scope inline where they are referred. Yes, I agree: now that update script doesn't touch the `.nix` file, we can easily do it. Done in the latest push.
