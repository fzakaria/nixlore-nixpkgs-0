From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctagdrc: init at 0.1.1
Date: Sun, 21 Sep 2025 13:56:59 +0000
Message-ID: <443017.rc2366242700@nixpkgs.nixlore.dev>
In-Reply-To: <443017.rc2366164435@nixpkgs.nixlore.dev>
References: <443017@nixpkgs.nixlore.dev> <443017.rc2366164435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443017#discussion_r2366242700
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctagdrc/package.nix b/pkgs/by-name/ct/ctagdrc/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +    cp -r "CTAGDRC_artefacts/Release/VST3/CTAGDRC.vst3" $out/lib/vst3
> +
> +    runHook postInstall
> +  '';
> +
> +  # JUCE dlopens these, make sure they are in rpath
> +  # Otherwise, segfault will happen
> +  NIX_LDFLAGS = (

like https://github.com/NixOS/nixpkgs/blob/c9f8e9942a6f78de6741419f05ac23ec4f7d3d92/pkgs/by-name/ql/qlog/package.nix#L24
