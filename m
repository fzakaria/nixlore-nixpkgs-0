From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: build failures
Date: Sun, 23 Nov 2025 17:14:29 +0000
Message-ID: <461605.c3568165109@nixpkgs.nixlore.dev>
In-Reply-To: <461605@nixpkgs.nixlore.dev>
References: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3568165109
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spiage wrote:
> but ollama's response without nixpkgs.config.cudaSupport = true is too slow I think I need to open a new issue about python3.13-rapidocr-onnxruntime build failure

My workaround is to enable CUDA on ollama specifically:
```sh
  services.ollama = {
    enable = true;
    acceleration = "cuda";
  };
```

Then I set `nixpkgs.config.cudaSupport = false` to avoid build issues.
