From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.openwakeword: init at 0.6.0
Date: Tue, 05 May 2026 18:11:06 +0000
Message-ID: <516731.rc3190590991@nixpkgs.nixlore.dev>
In-Reply-To: <516731@nixpkgs.nixlore.dev>
References: <516731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516731#discussion_r3190590991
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

```suggestion
  postInstall = ''
    dest="$out/${python.sitePackages}/openwakeword/resources/models"
    install -Dm644 ${embeddingTflite}      "$dest/embedding_model.tflite"
    install -Dm644 ${embeddingOnnx}        "$dest/embedding_model.onnx"
    install -Dm644 ${melspectrogramTflite} "$dest/melspectrogram.tflite"
    install -Dm644 ${melspectrogramOnnx}   "$dest/melspectrogram.onnx"
    install -Dm644 ${sileroVad}            "$dest/silero_vad.onnx"
  '';
```
1. do not hardcode site-packages path, your original way won't work on python314 or 312
2. `install` already sorta combines `mkdir -p` and `cp`

---

alternative code using concatenation:
```suggestion
  postInstall =
    lib.concatMapStrings
      (file: ''
        install -Dm644 ${file} $out/${python.sitePackages}/openwakeword/resources/models/${file.name}
      '')
      [
        embeddingTflite
        embeddingOnnx
        melspectrogramTflite
        melspectrogramOnnx
        sileroVad
      ];
```
