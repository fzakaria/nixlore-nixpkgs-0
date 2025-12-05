From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flashinfer: jit broken
Date: Fri, 05 Dec 2025 14:37:56 +0000
Message-ID: <443227.c3617187949@nixpkgs.nixlore.dev>
In-Reply-To: <443227@nixpkgs.nixlore.dev>
References: <443227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443227#issuecomment-3617187949
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using the following override right now, and everything works:
```
myVllm = ((pkgs.vllm.overridePythonAttrs (oldAttrs: {
      dependencies = with pkgs; [
        ninja
        cudaPackages.cuda_nvcc
        cudaPackages.cudatoolkit
        cudaPackages.cuda_cudart
      ] ++ oldAttrs.dependencies;
    })).overrideAttrs (oldAttrs: {
      postInstall = (oldAttrs.postInstall or "") + ''
        wrapProgram "$out/bin/vllm" \
          --set LIBRARY_PATH ${pkgs.cudaPackages.cuda_cudart}/lib \
          --set CUDA_HOME ${pkgs.cudaPackages.cudatoolkit}
      '';
    }));
```

I manually cleared the flashinfer cache, and it works when running it as my user.

Running it as a service is still having issues with ninja right now, and it takes 45 minutes to compile vllm, so iterating is slow.
