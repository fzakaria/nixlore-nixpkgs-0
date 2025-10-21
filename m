From: "Marven11" <Marven11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm
Date: Tue, 21 Oct 2025 23:46:35 +0000
Message-ID: <450190.c3429948056@nixpkgs.nixlore.dev>
In-Reply-To: <450190@nixpkgs.nixlore.dev>
References: <450190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450190#issuecomment-3429948056
X-GitHub-Login: Marven11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see

```shell
nix-build --pure https://github.com/NixOS/nixpkgs/archive/5e2a59a5b1a82f89f2c7e598302a9cacebb72a67.tar.gz --arg config '{ allowUnfree = true; cudaSupport = true; }' --attr python313Packages.vllm
```

It grabs everything from the cache

```shell
unpacking 'https://github.com/NixOS/nixpkgs/archive/5e2a59a5b1a82f89f2c7e598302a9cacebb72a67.tar.gz' into the Git cache...                                                                                                              
these 19 paths will be fetched (440.42 MiB download, 1850.88 MiB unpacked):                                                                                                                                                             
  /nix/store/nb4sm0lp5j07kmns16xnl11j6kvv0cvr-ffmpeg-full-6.1.2-data                                                                                                                                                                    
  /nix/store/xjam6q5bamdg57xnj7vrp38qzclabdqa-ffmpeg-full-6.1.2-lib                                                                                                                                                                     
  /nix/store/a6ji1dm59z8sz2f71xm7bl75v1g2ms25-python3.13-airportsdata-20251008                                                                                                                                                          
  /nix/store/dwi0clz17bybn266n0vhszzfgj49z53k-python3.13-bitsandbytes-0.48.1                                                                                                                                                            
  /nix/store/8qxf9g6r9n2sy3hjmn1rxcinp4hwz5kk-python3.13-compressed-tensors-0.11.0                                                                                                                                                      
  /nix/store/l8qn6n51b185fxhnjnxbb5hbz0jqimy5-python3.13-datasets-4.0.0                                                                                                                                                                 
  /nix/store/b90kfwhrg75pm4551db6x70zwqjxy8jz-python3.13-huggingface-hub-0.35.3                                                                                                                                                         
  /nix/store/ls6ph55z9y4y46nd7f02flg5s4vnzb5n-python3.13-llguidance-1.2.0                                                                                                                                                               
  /nix/store/dd79bphiz02adx1maifyn1jwdc3g45f1-python3.13-mistral-common-1.8.4                                                                                                                                                           
  /nix/store/shrylavf7mq8smzk2hlgcdysyv2javnz-python3.13-outlines-1.2.3                                                                                                                                                                 
  /nix/store/ir833111qrpmgmpc5rl3n5zn404k99iz-python3.13-outlines-core-0.2.11                                                                                                                                                           
  /nix/store/b6ybsbp23mnl2fa19hx07b6n81g0asvx-python3.13-ray-2.50.1                                                                                                                                                                     
  /nix/store/wfr4xkxi6z410f3hfshcp9cb0kjkmw5f-python3.13-tokenizers-0.22.1                                                                                                                                                              
  /nix/store/k6wy2y10gf9kd5rwksgz6yph2rxq1q12-python3.13-torchaudio-2.8.0                                                                                                                                                               
  /nix/store/0g38cwry3bvj71kwwa8ky7qc7451zig5-python3.13-transformers-4.57.1                                                                                                                                                            
  /nix/store/k85gz5pxy1h21ara3w4grpa0y4vl8435-python3.13-trove-classifiers-2025.8.26.11                                                                                                                                                 
  /nix/store/i5bmplycjahrrgavnx0cy4mnvwd011yw-python3.13-vllm-0.11.0                                                                                                                                                                    
  /nix/store/gs80ln3fnw25y59diq9jhjy70b3z7671-python3.13-xgrammar-0.1.24                                                                                                                                                                
  /nix/store/p51k07azy3h6jxjid6alr3pmjqrs9ai5-samba-4.22.5                                                                                                                                                                              
copying path '/nix/store/nb4sm0lp5j07kmns16xnl11j6kvv0cvr-ffmpeg-full-6.1.2-data' from 'https://nix-community.cachix.org'...                                                                                                            
copying path '/nix/store/a6ji1dm59z8sz2f71xm7bl75v1g2ms25-python3.13-airportsdata-20251008' from 'https://cache.nixos.org'...
copying path '/nix/store/b90kfwhrg75pm4551db6x70zwqjxy8jz-python3.13-huggingface-hub-0.35.3' from 'https://cache.nixos.org'...
copying path '/nix/store/ls6ph55z9y4y46nd7f02flg5s4vnzb5n-python3.13-llguidance-1.2.0' from 'https://nix-community.cachix.org'...
copying path '/nix/store/k85gz5pxy1h21ara3w4grpa0y4vl8435-python3.13-trove-classifiers-2025.8.26.11' from 'https://cache.nixos.org'...
copying path '/nix/store/dd79bphiz02adx1maifyn1jwdc3g45f1-python3.13-mistral-common-1.8.4' from 'https://nix-community.cachix.org'...
copying path '/nix/store/b6ybsbp23mnl2fa19hx07b6n81g0asvx-python3.13-ray-2.50.1' from 'https://cache.nixos.org'...                                                                                                                      
copying path '/nix/store/p51k07azy3h6jxjid6alr3pmjqrs9ai5-samba-4.22.5' from 'https://cache.nixos.org'...                                                                                                                               
copying path '/nix/store/ir833111qrpmgmpc5rl3n5zn404k99iz-python3.13-outlines-core-0.2.11' from 'https://nix-community.cachix.org'...
copying path '/nix/store/dwi0clz17bybn266n0vhszzfgj49z53k-python3.13-bitsandbytes-0.48.1' from 'https://nix-community.cachix.org'...
copying path '/nix/store/wfr4xkxi6z410f3hfshcp9cb0kjkmw5f-python3.13-tokenizers-0.22.1' from 'https://cache.nixos.org'...
copying path '/nix/store/l8qn6n51b185fxhnjnxbb5hbz0jqimy5-python3.13-datasets-4.0.0' from 'https://cache.nixos.org'...                                                                                                                  
copying path '/nix/store/0g38cwry3bvj71kwwa8ky7qc7451zig5-python3.13-transformers-4.57.1' from 'https://nix-community.cachix.org'...
copying path '/nix/store/xjam6q5bamdg57xnj7vrp38qzclabdqa-ffmpeg-full-6.1.2-lib' from 'https://nix-community.cachix.org'...
copying path '/nix/store/k6wy2y10gf9kd5rwksgz6yph2rxq1q12-python3.13-torchaudio-2.8.0' from 'https://nix-community.cachix.org'...
copying path '/nix/store/8qxf9g6r9n2sy3hjmn1rxcinp4hwz5kk-python3.13-compressed-tensors-0.11.0' from 'https://nix-community.cachix.org'...
copying path '/nix/store/shrylavf7mq8smzk2hlgcdysyv2javnz-python3.13-outlines-1.2.3' from 'https://nix-community.cachix.org'...
copying path '/nix/store/gs80ln3fnw25y59diq9jhjy70b3z7671-python3.13-xgrammar-0.1.24' from 'https://nix-community.cachix.org'...
copying path '/nix/store/i5bmplycjahrrgavnx0cy4mnvwd011yw-python3.13-vllm-0.11.0' from 'https://nix-community.cachix.org'...
/nix/store/i5bmplycjahrrgavnx0cy4mnvwd011yw-python3.13-vllm-0.11.0
```

But it cannot detect cuda without LD_LIBRARY_PATH

```
LD_LIBRARY_PATH=/run/opengl-driver/lib result/bin/vllm 
/nix/store/0xkyni1ik0pnqi3wlb3v666k3ap34qca-python3.13-torch-2.8.0/lib/python3.13/site-packages/torch/cuda/__init__.py:63: FutureWarning: The pynvml package is deprecated. Please install nvidia-ml-py instead. If you did not install pynvml directly, please report this to the maintainers of the package that installed pynvml for you.
  import pynvml  # type: ignore[import]
INFO 10-22 07:38:28 [__init__.py:216] Automatically detected platform cuda.
```

```
VLLM_LOGGING_LEVEL=DEBUG result/bin/vllm
/nix/store/0xkyni1ik0pnqi3wlb3v666k3ap34qca-python3.13-torch-2.8.0/lib/python3.13/site-packages/torch/cuda/__init__.py:63: FutureWarning: The pynvml package is deprecated. Please install nvidia-ml-py instead. If you did not install pynvml directly, please report this to the maintainers of the package that installed pynvml for you.
  import pynvml  # type: ignore[import]
DEBUG 10-22 07:39:29 [plugins/__init__.py:28] No plugins for group vllm.platform_plugins found.
DEBUG 10-22 07:39:29 [platforms/__init__.py:34] Checking if TPU platform is available.
DEBUG 10-22 07:39:29 [platforms/__init__.py:52] TPU platform is not available because: No module named 'libtpu'
DEBUG 10-22 07:39:29 [platforms/__init__.py:58] Checking if CUDA platform is available.
DEBUG 10-22 07:39:29 [platforms/__init__.py:82] Exception happens when checking CUDA platform: NVML Shared Library Not Found
DEBUG 10-22 07:39:29 [platforms/__init__.py:99] CUDA platform is not available because: NVML Shared Library Not Found
DEBUG 10-22 07:39:29 [platforms/__init__.py:106] Checking if ROCm platform is available.
DEBUG 10-22 07:39:29 [platforms/__init__.py:120] ROCm platform is not available because: No module named 'amdsmi'
DEBUG 10-22 07:39:29 [platforms/__init__.py:127] Checking if XPU platform is available.
DEBUG 10-22 07:39:29 [platforms/__init__.py:146] XPU platform is not available because: No module named 'intel_extension_for_pytorch'
DEBUG 10-22 07:39:29 [platforms/__init__.py:153] Checking if CPU platform is available.
INFO 10-22 07:39:29 [platforms/__init__.py:220] No platform detected, vLLM is running on UnspecifiedPlatform
```

I'm happy with `python313Packages.vllm` and `LD_LIBRARY_PATH` and I wish I had known this from the beginning, but I use `pkgs.vllm` initially. I tried to build it with

```
nix-build --pure https://github.com/NixOS/nixpkgs/archive/0b4defa2584313f3b781240b29d61f6f9f7e0df3.tar.gz --arg config '{ allowUnfree = true; cudaSupport = true; }' --attr vllm --cores 1
```

It triggers building vllm, which is weird.

To check if it builds, I'm still waiting for the build to complete.
