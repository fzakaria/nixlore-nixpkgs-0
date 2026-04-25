From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Sat, 25 Apr 2026 09:00:53 +0000
Message-ID: <498040.c4318597412@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4318597412
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @d-goldin @CertainLach might I suggest using `pythonRemoveDeps` instead of patching the requirements files? see [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook). ex:
> 
> ```diff
>   pythonRemoveDeps = [
>     "flashinfer-cubin"
>     "nvidia-cudnn-frontend"
> 
>     # QuACK and Cutlass DSL seem to be added only for FA4
>     # which in our case handles its own deps
>     "nvidia-cutlass-dsl"
>     "quack-kernels"
>   ];
> ```

Will try to switch to it. Not sure why I did it the other way around, maybe it didn't work with the structure they have with the `requirements/*` folder.

**Edit**: Tried, seems to work fine. So yeah, cleaner to do it that way. Will add a commit later.
