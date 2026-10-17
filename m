From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: add syclSupport; llama-cpp-sycl: init at 0.6.0
Date: Sat, 17 Oct 2026 23:29:18 +0000
Message-ID: <575183.rc4304968145@nixpkgs.nixlore.dev>
In-Reply-To: <575183.rc4303277695@nixpkgs.nixlore.dev>
References: <575183@nixpkgs.nixlore.dev> <575183.rc4303277695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575183#discussion_r4304968145
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -215,7 +239,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      installShellCompletion --cmd llama-server --bash <($out/bin/llama-server --completion-bash)
>    '';
> 
> -  doCheck = true;
> +  # The SYCL backend exits when it finds no device, and the sandbox has no GPU.
> +  doCheck = !syclSupport;

Yes. ggml_check_sycl queries the devices for the async memory check before its no-device handling, and exits on the exception. GGML_SYCL_USE_ASYNC_MEM_OP=0 skips that check, so I set it in preCheck like GGML_METAL_DEVICES=0. All 48 tests pass now.
