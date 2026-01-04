From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: crash with semantic_search enabled
Date: Sun, 04 Jan 2026 21:12:23 +0000
Message-ID: <476181.c3708430524@nixpkgs.nixlore.dev>
In-Reply-To: <476181@nixpkgs.nixlore.dev>
References: <476181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476181#issuecomment-3708430524
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't repro this on a blank instance, wondering if I need any data to trigger.

```nix
  services.frigate = {
    enable = true;
    hostname = "frigate.local";
    settings = {
      cameras = { };
      semantic_search = {
        enabled = true;
        reindex = false;
      };
    };
  };
```

```
frigate[1455978]: [2026-01-04 22:06:59] frigate.api.fastapi_app        INFO    : Starting FastAPI app
frigate[1455978]: [2026-01-04 22:06:59] frigate.api.fastapi_app        INFO    : FastAPI started
frigate[1455978]: [2026-01-04 22:07:09] frigate.util.downloader        INFO    : Downloading complete: https://huggingface.co/jinaai/jina-clip-v1/resolve/main/onnx/vision_model_quantized.onnx
frigate[1455978]: [2026-01-04 22:07:09] frigate.util.downloader        INFO    : Downloading model file from: https://huggingface.co/jinaai/jina-clip-v1/resolve/main/preprocessor_config.json
frigate[1455978]: [2026-01-04 22:07:09] frigate.util.downloader        INFO    : Downloading complete: https://huggingface.co/jinaai/jina-clip-v1/resolve/main/preprocessor_config.json
frigate[1455978]: [2026-01-04 22:07:20] frigate.util.downloader        INFO    : Downloading complete: https://huggingface.co/jinaai/jina-clip-v1/resolve/main/onnx/text_model_fp16.onnx
frigate[1455978]: [2026-01-04 22:07:20] frigate.embeddings.onnx.jina_v1_embedding INFO    : Downloading jinaai/jina-clip-v1 tokenizer
```
