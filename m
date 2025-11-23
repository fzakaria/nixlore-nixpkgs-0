From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: build failures
Date: Sun, 23 Nov 2025 17:38:47 +0000
Message-ID: <461605.c3568184115@nixpkgs.nixlore.dev>
In-Reply-To: <461605@nixpkgs.nixlore.dev>
References: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3568184115
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@spiage](https://github.com/spiage) wrote:
> 
> > but ollama's response without nixpkgs.config.cudaSupport = true is too slow I think I need to open a new issue about python3.13-rapidocr-onnxruntime build failure
> 
> My workaround is to enable CUDA on ollama specifically:
> 
>   services.ollama = {
>     enable = true;
>     acceleration = "cuda";
>   };
> Then I set `nixpkgs.config.cudaSupport = false` to avoid build issues.

There is some opened and closed issues with rapidocr-onnxruntime, and I use this as a workaround from their discussions =)
```
  nixpkgs.overlays = [ (final: prev: {
    pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [ (pyfinal: pyprev: {
      rapidocr-onnxruntime = pyprev.rapidocr-onnxruntime.overridePythonAttrs (oldAttrs: {
        doCheck = false;
        doInstallCheck = false;
        dontCheck = true;
      });
    }) ];
  }) ];  
```
https://github.com/spiage/nixos-config/blob/ac4319c79414d16d2f2eb4ef58ee73c6f6f94ce5/machines/i9.nix#L181-L189
