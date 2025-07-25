From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: init at 1.2.12
Date: Fri, 25 Jul 2025 02:45:24 +0000
Message-ID: <425819.rc2230021280@nixpkgs.nixlore.dev>
In-Reply-To: <425819.patch.d63cfc8af389@nixpkgs.nixlore.dev>
References: <425819@nixpkgs.nixlore.dev> <425819.patch.d63cfc8af389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425819#discussion_r2230021280
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +  # needs to be declared twice annoyingly
> +  ORT_STRATEGY = "system";
> +  postInstall = ''
> +    # Wrap binary with environment variables to let onyx load
> +      wrapProgram $out/bin/rapidraw \
> +        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs} \
> +        --set ORT_STRATEGY "system" \
> +        --set ORT_DYLIB_PATH "$out/lib/RapidRAW/resources/libonnxruntime.so"

So we are not using `onnxruntime` we provide?
