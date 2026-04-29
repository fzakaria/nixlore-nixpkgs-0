From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Wed, 29 Apr 2026 20:37:47 +0000
Message-ID: <514587.rc3164015414@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3158099804@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3158099804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3164015414
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
> [...]
> +It is not permitted to submit automated contributions without any manual review or intervention, outside of standard community automation.
> +Automation without any manual review must not be used as the sole arbiter of whether to merge a change.
> +
> +## Transparency
> +
> +All covered use of automated tooling for a contribution must be disclosed as part of that contribution.
> +
> +In the case of LLM‐based AI tooling used for commits, this **must** be in the form of a Git commit trailer in the format `Assisted-by: AGENT_NAME:MODEL_VERSION`.

> For example, what would be the best form amongst the following?

@hoh all of the examples you listed below have a `/` where a `:` should be per the policy described above, and the 1st and 4th example also use a colon for quantization specifiers (the only place where a colon is used in model releases anyway).

All of this definitely requires clarification, and official examples would be useful.

I imagine it like:

- `opencode:qwen3.6-35b-a3b` (downsides: no quantization specifier)
- `opencode:qwen3.6-35b-a3b:q4_k_m` (downsides: none, but watch out for the second colon if parsing via automation)
- `opencode:unsloth/qwen3.6-35b-a3b-gguf:q4_k_m` (downsides: a little more verbose, though this form can be useful if using obscure finetunes/quants/variants; implied huggingface link)
- `opencode:hf.co/unsloth/qwen3.6-35b-a3b-gguf:q4_k_m` (downsides: a lot more verbose, but extremely specific; I could paste this into llama.cpp and get the exact same model you're running, save for the sampler parameters, which seem to be a matter of taste anyway, it seems)
- `github.com/simonw/llm:<any of the above>` (downsides: **extremely long**, but also has a direct link to the harness. One could even do a specific commit, or point to a fork if harness is customized; still doesn't fully capture the workflow, and can't hope to, because some harnesses allow plugins for a total conversion into something else entirely; also, excludes non-OSS harnesses, which to me feels like a good thing, but some proprietary/unpublished harness users will rightfully object, and soon I may be among the latter)
