From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] galene-stt: init at 0.4; nixos/galene-stt: init
Date: Tue, 10 Nov 2026 12:42:36 +0000
Message-ID: <583596.rc4524976532@nixpkgs.nixlore.dev>
In-Reply-To: <583596.patch.b22b9de32691@nixpkgs.nixlore.dev>
References: <583596@nixpkgs.nixlore.dev> <583596.patch.b22b9de32691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583596#discussion_r4524976532
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galene-stt/package.nix b/pkgs/by-name/ga/galene-stt/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ldflags = [ "-s" ];
> +
> +  passthru = {
> +    # This model is licensed mit: https://github.com/openai/whisper#license
> +    testModel = fetchurl {
> +      url = "https://huggingface.co/ggerganov/whisper.cpp/resolve/5359861c739e955e79d9a303bcbc70fb988958b1/ggml-tiny.en.bin";
> +      hash = "sha256-kh5M+Ghv3Zk9zQgaXaW2w2W/3hFi5ysI11rHUomSCx8=";
> +    };

This should be defined in the test instead of here. I don't think keeping it up-to-date would be particularly interesting for us, if that's the intention.
