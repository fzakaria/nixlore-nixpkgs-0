From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llama-swap: 224 -> 240; nixos/llama-swap: share model cache with llama-cpp
Date: Thu, 16 Jul 2026 14:18:21 +0000
Message-ID: <541027.rc3596233587@nixpkgs.nixlore.dev>
In-Reply-To: <541027.rc3595495535@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev> <541027.rc3595495535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027#discussion_r3596233587
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -130,6 +139,11 @@ in
>          Restart = "on-failure";
>          RestartSec = 3;
>  
> +        CacheDirectory = if cfg.useLlamaCppCacheDir then "llama-cpp" else "llama-swap";
> +        Environment = [
> +          "LLAMA_CACHE=/var/cache/${config.systemd.services.llama-swap.serviceConfig.CacheDirectory}"
> +        ];
> +

The whole reason why I am doing this is because if the `-hf` argument is used and `llama-server` tries to download a model then this will happen:
```bash
0.02.757.930 E get_repo_commit: error: filesystem error: cannot create directories: Read-only file system [/.cache/huggingface/hub/models--HauhauCS--Gemma4-12B-QAT-Uncensored-HauhauCS-Balanced/refs]
0.02.757.933 W get_repo_files: failed to resolve commit for HauhauCS/Gemma4-12B-QAT-Uncensored-HauhauCS-Balanced
0.02.757.941 I cmn  common_param: common_params_print_info: verbosity = 3 (adjust with the `-lv N` CLI arg)
0.02.870.190 I srv          init: The UI is disabled
0.02.870.193 I srv          init: Use --ui/--no-ui (or deprecated --webui/--no-webui) to enable/disable
0.02.871.554 I srv    load_model: loading model 'HauhauCS/Gemma4-12B-QAT-Uncensored-HauhauCS-Balanced:Q4_K_M'
0.02.871.606 E llama_model_load_from_file_impl: exactly one out metadata, path_model, and file must be defined
0.02.871.626 W srv    load_model: [spec] failed to measure MTP context memory: failed to load model
0.02.871.629 E llama_model_load_from_file_impl: exactly one out metadata, path_model, and file must be defined
0.02.871.633 E common_fit_params: encountered an error while trying to fit params to free device memory: failed to load model
0.02.871.633 E llama_model_load_from_file_impl: exactly one out metadata, path_model, and file must be defined
0.02.871.634 E cmn  common_init_: failed to load model ''
0.02.871.634 E srv    load_model: failed to load model, ''
0.02.871.635 I srv    operator(): operator(): cleaning up before exit...
0.02.872.969 E srv  llama_server: exiting due to model loading error
```

the same happens with this:
```nix
systemd.services.llama-swap.serviceConfig = {
  CacheDirectory = "llama-cpp";
  # Environment = [ "LLAMA_CACHE=/var/cache/llama-cpp" ];
};
```

Only when LLAMA_CACHE is set does the `-hf` argument work in llama.cpp.
Therefore it should be always set regardless of whether the cache dir is `llama-cpp` or `llama-swap`.
Otherwise there is no point in the cache directory existing.
