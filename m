From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlsplitter: init at 0.2.0
Date: Sun, 09 Nov 2025 11:40:01 +0000
Message-ID: <459971.rc2507925763@nixpkgs.nixlore.dev>
In-Reply-To: <459971.rc2507829721@nixpkgs.nixlore.dev>
References: <459971@nixpkgs.nixlore.dev> <459971.rc2507829721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459971#discussion_r2507925763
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

Upstream recommends not using avx512 even if the HW supports it: https://github.com/ZL-Audio/ZLEqualizer#clone-and-build

IIUC, the actual code that will be ran, is decided at runtime by the plugin.
``stdenv.hostPlatform.avxSupport`` seems to be a compile time thing, correct?

@zsliu98, what are your thoughts on this?
