From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlsplitter: init at 0.2.0
Date: Sun, 09 Nov 2025 17:39:51 +0000
Message-ID: <459971.rc2508213342@nixpkgs.nixlore.dev>
In-Reply-To: <459971.rc2507829721@nixpkgs.nixlore.dev>
References: <459971@nixpkgs.nixlore.dev> <459971.rc2507829721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459971#discussion_r2508213342
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlsplitter/package.nix b/pkgs/by-name/zl/zlsplitter/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  # LTO needs special setup on Linux
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail 'juce::juce_recommended_lto_flags' '# Not forcing LTO'
> +  '';
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "KFR_ARCHS" (if clangStdenv.isAarch64 then "neon64" else "sse2;avx;avx2"))

It seems to me that this way, the capabilities of the building machine will possibly limit what code runs on the users machine, no?

Disclosure:  I understand too little about this stuff, so I asked an LLM.
