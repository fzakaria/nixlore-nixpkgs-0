From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add vulkan acceleration option
Date: Sun, 23 Nov 2025 11:23:27 +0000
Message-ID: <463430.rc2554001229@nixpkgs.nixlore.dev>
In-Reply-To: <463430.rc2548088865@nixpkgs.nixlore.dev>
References: <463430@nixpkgs.nixlore.dev> <463430.rc2548088865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463430#discussion_r2554001229
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -196,6 +198,9 @@ in
>          }
>          // lib.optionalAttrs (cfg.rocmOverrideGfx != null) {
>            HSA_OVERRIDE_GFX_VERSION = cfg.rocmOverrideGfx;
> +        }
> +        // lib.optionalAttrs (cfg.acceleration == "vulkan") {
> +          OLLAMA_VULKAN = "1";

For reference, this is what `ollama serve` logs show me (with `OLLAMA_VULKAN=0`):

```
time=2025-11-23T06:20:16.134-05:00 level=INFO source=routes.go:1544 msg="server config" env="map[CUDA_VISIBLE_DEVICES: GGML_VK_VISIBLE_DEVICES: GPU_DEVICE_ORDINAL: HIP_VISIBLE_DEVICES: HSA_OVERRIDE_GFX_VERSION: HTTPS_PROXY: HTTP_PROXY: NO_PROXY: OLLAMA_CONTEXT_LENGTH:4096 OLLAMA_DEBUG:INFO OLLAMA_FLASH_ATTENTION:false OLLAMA_GPU_OVERHEAD:0 OLLAMA_HOST:http://127.0.0.1:11434 OLLAMA_KEEP_ALIVE:5m0s OLLAMA_KV_CACHE_TYPE: OLLAMA_LLM_LIBRARY: OLLAMA_LOAD_TIMEOUT:5m0s OLLAMA_MAX_LOADED_MODELS:0 OLLAMA_MAX_QUEUE:512 OLLAMA_MODELS:/home/abysssol/.ollama/models OLLAMA_MULTIUSER_CACHE:false OLLAMA_NEW_ENGINE:false OLLAMA_NOHISTORY:false OLLAMA_NOPRUNE:false OLLAMA_NUM_PARALLEL:1 OLLAMA_ORIGINS:[http://localhost https://localhost http://localhost:* https://localhost:* http://127.0.0.1 https://127.0.0.1 http://127.0.0.1:* https://127.0.0.1:* http://0.0.0.0 https://0.0.0.0 http://0.0.0.0:* https://0.0.0.0:* app://* file://* tauri://* vscode-webview://* vscode-file://*] OLLAMA_REMOTES:[ollama.com] OLLAMA_SCHED_SPREAD:false OLLAMA_VULKAN:false ROCR_VISIBLE_DEVICES: http_proxy: https_proxy: no_proxy:]"
time=2025-11-23T06:20:16.135-05:00 level=INFO source=images.go:522 msg="total blobs: 16"
time=2025-11-23T06:20:16.135-05:00 level=INFO source=images.go:529 msg="total unused blobs removed: 0"
time=2025-11-23T06:20:16.135-05:00 level=INFO source=routes.go:1597 msg="Listening on 127.0.0.1:11434 (version 0.12.11)"
time=2025-11-23T06:20:16.136-05:00 level=INFO source=runner.go:67 msg="discovering available GPUs..."
time=2025-11-23T06:20:16.136-05:00 level=INFO source=server.go:392 msg="starting runner" cmd="/nix/store/7w88z4l7jh7cni7g95yz34mrihzrfbzn-ollama-0.12.11/bin/ollama runner --ollama-engine --port 42359"
time=2025-11-23T06:20:16.173-05:00 level=INFO source=types.go:42 msg="inference compute" id=00000000-0c00-0000-0000-000000000000 filter_id="" library=Vulkan compute=0.0 name=Vulkan0 description="AMD Radeon Graphics (RADV RAPHAEL_MENDOCINO)" libdirs=ollama driver=0.0 pci_id=0000:0c:00.0 type=iGPU total="31.5 GiB" available="30.2 GiB"
```
