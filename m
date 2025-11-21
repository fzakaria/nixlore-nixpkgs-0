From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectralsuite: init at 2.2.0
Date: Fri, 21 Nov 2025 09:56:34 +0000
Message-ID: <463653.rc2549186345@nixpkgs.nixlore.dev>
In-Reply-To: <463653.patch.a778ae832ea1@nixpkgs.nixlore.dev>
References: <463653@nixpkgs.nixlore.dev> <463653.patch.a778ae832ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463653#discussion_r2549186345
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectralsuite/package.nix b/pkgs/by-name/sp/spectralsuite/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +    in
> +    ''
> +      runHook preInstall
> +
> +      ${lib.concatStringsSep "\n" (map mkPlugin plugins)}
> +
> +      runHook postInstall
> +    '';

this can be done with a Bash loop alone: 
```sh
mkdir -p $out/lib/vst3
for plugin in BinScrambler FrequencyMagnet FrequencyShift Morph PhaseLock SinusoidalShapedFilter SpectralGate; do
  cp -r $plugin/*_artefacts/Release/VST3/*.vst3 $out/lib/vst3
done
```
