From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-outlines-1.2.3
Date: Fri, 26 Dec 2025 20:46:04 +0000
Message-ID: <471697.c3693349041@nixpkgs.nixlore.dev>
In-Reply-To: <471697@nixpkgs.nixlore.dev>
References: <471697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471697#issuecomment-3693349041
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware of this issue. It happens because when importing `llama-cpp-python` (which happens during `outline`'s `pythonImportsCheckHook` because importing  `outline` imports `llama_cpp`) because `llama_cpp` `dlopen`'s `libllama.so` which `dlopen`'s `libcuda.so`. `libcuda.so` is provided by the Nvidia driver which is not available in the nix sandbox.

#465751 is a poor workaround which disables `pythonImportsCheckHook` when `cudaSupport` is enabled. However, the problem is now forwarded to all packages that import `llama_cpp`, such as `outlines` and `vllm`.

We have three solutions:
1. Disable [the (recently introduced) hook](https://github.com/NixOS/nixpkgs/pull/459416) that removes the stubs from the runpath. This solution was implemented in https://github.com/NixOS/nixpkgs/pull/468659, but @ConnorBaker argues that it is not acceptable and that we should keep the stubs out at all cost.
2. Disable `pythonImportsCheck` for all packages impacted. This means applying the same workaround is in https://github.com/NixOS/nixpkgs/pull/465751 to `outlines` and `vllm`.
3. **[the hardest, but cleanest solution]** Patch `llama-cpp-python` itself to not load `libllama.so` at `import` time. This is not trivial, but probably not impossible either. @abetlen, is there a reason why `libllama.so` could not be lazy loaded?

Maybe we should go for (2) to unblock the situation in the short term.
