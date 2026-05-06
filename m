From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.openwakeword: init at 0.6.0
Date: Wed, 06 May 2026 03:52:36 +0000
Message-ID: <516731.rc3192887809@nixpkgs.nixlore.dev>
In-Reply-To: <516731.rc3190590991@nixpkgs.nixlore.dev>
References: <516731@nixpkgs.nixlore.dev> <516731.rc3190590991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516731#discussion_r3192887809
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openwakeword/default.nix b/pkgs/development/python-modules/openwakeword/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    dest="$out/lib/python3.13/site-packages/openwakeword/resources/models"
> +    mkdir -p "$dest"
> +    cp ${embeddingTflite}      "$dest/embedding_model.tflite"
> +    cp ${embeddingOnnx}        "$dest/embedding_model.onnx"
> +    cp ${melspectrogramTflite} "$dest/melspectrogram.tflite"
> +    cp ${melspectrogramOnnx}   "$dest/melspectrogram.onnx"
> +    cp ${sileroVad}            "$dest/silero_vad.onnx"
> +  '';

ight, don't split the information between this thread and top level, write all in one place

you must add `python` to the package's top args -- this is the python it's built with. and `python.sitePackages` is a string, it shouldn't call anything

```nix
nix-repl> "dest=$out/${python3.sitePackages}/openwakeword/resources/models"
"dest=$out/lib/python3.13/site-packages/openwakeword/resources/models"
```
