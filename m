From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:36:19 +0000
Message-ID: <525997.rc3378155798@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378155798
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    site="$out/${python.sitePackages}"
> +    mkdir -p "$site/prototext_codec_lib"
> +
> +    cp "target/release/libprototext_codec_lib${stdenv.hostPlatform.extensions.sharedLibrary}" \
> +       "$site/prototext_codec_lib/prototext_codec_lib.so"

The installed extension filename is hard-coded to `prototext_codec_lib.so`. Prefer using `python.extensionSuffix` for the destination filename so the module matches the Python interpreter’s expected extension suffix (often includes ABI tags). This increases portability across Python versions and build configurations.
