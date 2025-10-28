From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou-plugins-juce: init at 0.1.0
Date: Tue, 28 Oct 2025 13:44:45 +0000
Message-ID: <456010.rc2469638544@nixpkgs.nixlore.dev>
In-Reply-To: <456010.patch.f6e5f353191a@nixpkgs.nixlore.dev>
References: <456010@nixpkgs.nixlore.dev> <456010.patch.f6e5f353191a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456010#discussion_r2469638544
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix b/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/vst3
> +    ${lib.concatMapStringsSep "\n" (plugin: ''
> +      cp -r ${plugin}_artefacts/Release/VST3/${plugin}.vst3 $out/lib/vst3/
> +    '') finalAttrs.finalPackage.passthru.plugins}

Hmm you could still use a shell `*` glob pattern:


```suggestion
    cp -r *_artefacts/Release/VST3/*.vst3 $out/lib/vst3/
```

It should work.
