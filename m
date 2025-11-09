From: "bandithedoge" <bandithedoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlsplitter: init at 0.2.0
Date: Sun, 09 Nov 2025 17:15:40 +0000
Message-ID: <459971.rc2508191355@nixpkgs.nixlore.dev>
In-Reply-To: <459971.rc2507829721@nixpkgs.nixlore.dev>
References: <459971@nixpkgs.nixlore.dev> <459971.rc2507829721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459971#discussion_r2508191355
X-GitHub-Login: bandithedoge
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

> Could you give me an example or a hint of what you think the nix code should look like?

Something like this:

```nix
lib.cmakeFeature "KFR_ARCHS" (
  builtins.concatStringsSep ";" (
    with stdenv.hostPlatform;
    (lib.singleton "sse2" ++ lib.optional avxSupport "avx" ++ lib.optional avx2Support "avx2")
  )
)
```
