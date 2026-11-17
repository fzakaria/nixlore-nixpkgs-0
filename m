From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Tue, 17 Nov 2026 22:38:19 +0000
Message-ID: <521460.rc4606752341@nixpkgs.nixlore.dev>
In-Reply-To: <521460.rc4565358997@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev> <521460.rc4565358997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r4606752341
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight-stream/package.nix b/pkgs/by-name/gr/greenlight-stream/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +
> +    mkdir -p $out/lib/greenlight-stream $out/bin
> +
> +    cp -r packages/desktop/dist/linux-unpacked/* $out/lib/greenlight-stream/
> +
> +    makeWrapper $out/lib/greenlight-stream/greenlight-desktop $out/bin/greenlight-stream \
> +      --add-flags "--no-sandbox" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \

We shouldn't need to have `mesa` as an input generally. Have you tried without it?
