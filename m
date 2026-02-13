From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] watchman: 2025.10.13.00 -> 2026.01.19.00
Date: Fri, 13 Feb 2026 19:22:40 +0000
Message-ID: <481833.c3898965673@nixpkgs.nixlore.dev>
In-Reply-To: <481833@nixpkgs.nixlore.dev>
References: <481833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481833#issuecomment-3898965673
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running into the problem that @josh reported in https://github.com/NixOS/nixpkgs/pull/481833#issuecomment-3898449493, I tasked _Google Gemini_ with coming up with an attempted fix. We made it through something like seven rounds of increasing ambition. Here's the most elaborate workaround that it proposed for me to try:

Gemini-proposed overlay
```nix
nixpkgs.overlays = [
  (final: prev: {
    # 1. Rebuild Folly with explicit flags to avoid IFUNC/Assembly issues on ARM
    folly = prev.folly.overrideAttrs (old: {
      cmakeFlags = (old.cmakeFlags or []) ++ [
        "-DCHECK_FOR_SSE42=OFF" # Irrelevant but safe for ARM
        "-DFOLLY_HAVE_PCLMUL=OFF"
        "-DFOLLY_USE_LIBCPP=OFF"
      ];
      # Disable hardening on the library itself to ensure symbols aren't wrapped
      hardeningDisable = [ "all" ];
    });

    # 2. Patch Watchman to use the modified Folly and ignore IFUNC quirks
    watchman = prev.watchman.overrideAttrs (oldAttrs: {
      hardeningDisable = [ "all" ];
      
      buildInputs = (oldAttrs.buildInputs or []) ++ [ 
        final.folly.dev 
        final.folly 
      ];

      # Use 'env' to set variables; ensure -lfolly is explicitly provided
      env = {
        NIX_LDFLAGS = "-Wl,--unresolved-symbols=ignore-in-shared-libs -lfolly";
        NIX_CFLAGS_COMPILE = "-march=armv8-a+simd";
      };

      # If using CMake (common in unstable), force it to find the folly we just made
      cmakeFlags = (oldAttrs.cmakeFlags or []) ++ [
        "-DFOLLY_INCLUDE_DIR=${final.folly.dev}/include"
        "-DFOLLY_LIBRARY=${final.folly}/lib/libfolly.so"
      ];
    });
  })
];
```
That didn't help to fix the problem. I'm sharing it only to make evident several possible moves that _weren't_ effective.
