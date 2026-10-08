From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cudaPackages.cuda_tileiras: init
Date: Thu, 08 Oct 2026 23:33:31 +0000
Message-ID: <571916.c6071131452@nixpkgs.nixlore.dev>
In-Reply-To: <571916@nixpkgs.nixlore.dev>
References: <571916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571916#issuecomment-6071131452
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So apparently to actually compile a program, `tileiras` looks for `nvvm/lib64/libnvvm.so` or `lib/libnvvm.so.4` in the parent directory of the binary. To get it to compile an example (specifically the one here https://github.com/NVIDIA/cuda-rust/blob/main/cutile-rs/README.md) I had to use this in my dev shell (written by GPT 6.1 Sol medium with codex cli)
```nix
tileiras = pkgs.symlinkJoin {
  name = "cuda-tileiras-with-nvvm";
  paths = [cuda.libnvvm];
  postBuild = ''
    # tileiras resolves libnvvm relative to /proc/self/exe.
    mkdir -p "$out/bin"
    cp "${cuda.cuda_tileiras}/bin/tileiras" "$out/bin/tileiras"
  '';
};
```
I'm not sure what the appropriate solution is to make this work OOTB.

EDIT: `tileiras` checks `$CUDA_ROOT`, `$CUDA_HOME`, `$CUDA_PATH` for `libnvvm` in that order, so a wrapper setting `CUDA_ROOT=libnvvm` should be sufficient.
