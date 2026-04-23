From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Thu, 23 Apr 2026 08:31:33 +0000
Message-ID: <498040.c4302922461@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4302922461
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For mistral-common, I've opened #512667. vllm 0.19.0 depends on mistral-common>=1.10.0, and It looks like vllm 0.20.0 is about to be release which depends on mistral-common>=1.11.0.

@d-goldin @CertainLach might I suggest using `pythonRemoveDeps` instead of patching the requirements files? see [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook). ex:
```diff
  pythonRemoveDeps = [
    "flashinfer-cubin"
    "nvidia-cudnn-frontend"

    # QuACK and Cutlass DSL seem to be added only for FA4
    # which in our case handles its own deps
    "nvidia-cutlass-dsl"
    "quack-kernels"
  ];
```
