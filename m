From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] galene-stt: init at 0.4; nixos/galene-stt: init
Date: Tue, 10 Nov 2026 15:18:36 +0000
Message-ID: <583596.rc4526688311@nixpkgs.nixlore.dev>
In-Reply-To: <583596.patch.b22b9de32691@nixpkgs.nixlore.dev>
References: <583596@nixpkgs.nixlore.dev> <583596.patch.b22b9de32691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583596#discussion_r4526688311
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galene-stt/package.nix b/pkgs/by-name/ga/galene-stt/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-tqOrqQYCFq2g6maruEFB7bZqKT99fDHA8nfi1cdVkeg=";
> +
> +  patches = [
> +    # whisper.cpp uses dynamic backend loading (GGML_BACKEND_DL) in modern distributions,
> +    # requiring ggml_backend_load_all() to discover CPU/GPU backends.
> +    ./load-ggml-backends.patch

I suppose this fixes https://github.com/jech/galene-stt/issues/6, right?
