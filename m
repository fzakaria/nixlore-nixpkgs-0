From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Sat, 28 Mar 2026 14:23:06 +0000
Message-ID: <498040.c4148161765@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4148161765
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed I have now updated the original PR from earlier to only target the most minimal set of changes I needed to get thing to run for me. I did my tests with 2x3090 and Qwen 3.5 27b, might try some other model with a different architecture later, but my testing capabilities here are obviously limited. 

https://github.com/CertainLach/nixpkgs/pull/2/changes

@CertainLach; would incorporate this into your PR? I think it makes sense to ship this together.

Edit: But still re-compiling again after cleanup and rebase, just to be sure. Will take a few hrs.

Update:
- Fresh compile, all great (still 0.17.0 though, as per base branch/this PR)
- `cyankiwi/Qwen3.5-27B-AWQ-BF16-INT4` for FA2 and MTP works - AWQ works
- `deepseek-ai/DeepSeek-Coder-V2-Lite-Instruct` for FlashMLA works
- `hugging-quants/Meta-Llama-3.1-8B-Instruct-GPTQ-INT4`, GPTQ works
- All on Ampere. Can't test FA3 etc. Also, not any real benchmarks, just brief opencode interactions.
