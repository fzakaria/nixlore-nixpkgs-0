From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torchcodec: inherit cudaSupport from torch
Date: Wed, 11 Mar 2026 07:53:35 +0000
Message-ID: <498205.c4037207853@nixpkgs.nixlore.dev>
In-Reply-To: <498205@nixpkgs.nixlore.dev>
References: <498205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498205#issuecomment-4037207853
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The motivation is standardization. Currently torch downstream packages are split between `config.cudaSupport` and `torch.cudaSupport`:
> 
> **`torch.cudaSupport`**: `torchaudio`, `vllm`, `whisperx`, `bitsandbytes` **`config.cudaSupport`**: `torchcodec`, `pytorch3d`, `causal-conv1d`, `mamba-ssm`, `pytorch-metric-learning`
> 
> Both groups depend on `torch`; having CUDA without torch CUDA is never useful. `pytorch3d` even adds `assert cudaSupport -> torch.cudaSupport` to enforce this.
> 
> I don't share the aesthetic objection to `torch.cudaSupport`, to me it's the natural default for any package whose CUDA support is meaningless without torch's.
> 
> Happy to either expand this PR to cover all 5 `config.cudaSupport` holdouts, or shift to creating a PR to standardize on `config.cudaSupport` instead.

Thanks for clarifying. That's a noble goal, and your help is welcome.
In this case, I would be fine with harmonizing every `torch` consumer for which it makes sense to using `torch.cudaSupport`. I'll start by merging this one. Then, do a second PR for the rest of the packages.
