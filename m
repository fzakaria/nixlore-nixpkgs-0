From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: init at 1.12.25
Date: Tue, 24 Feb 2026 18:31:51 +0000
Message-ID: <489829.rc2848885778@nixpkgs.nixlore.dev>
In-Reply-To: <489829.rc2841902335@nixpkgs.nixlore.dev>
References: <489829@nixpkgs.nixlore.dev> <489829.rc2841902335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489829#discussion_r2848885778
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
> @@ -0,0 +1,231 @@
> [...]
> +  alsa-lib,
> +  eigen,
> +  gtest,
> +  nlohmann_json,
> +  onnxruntime,
> +
> +  # optional features
> +  cudaSupport ? onnxruntime.cudaSupport,

I mean, I was specifically talking about a scenario of opting **_OUT_** of cudaSupport for one package when global cudaSupport is set to true, not opting **_IN_** when it's not.
Just because there is another more supported way doesn't mean that it's always more convenient in each use case.
I explained why I find the way it was done in #347526 technically more correct and convenient in more situations than just doing `config.cudaSupport` and why it doesn't make anything worse when used without overrides because it just aliases to `config.cudaSupport` in another package.

But If it has to be `config.cudaSupport` for some reason you can just say that it has to, the only thing hurt will be convenience for some manual overrides.

I don't want this PR to stay open longer than it already did so I will change it to `config.cudaSupport` for now and if you read through my comment again and change your mind then I can change it back to `onnxruntime.cudaSupport` upon request.

**If not, you can mark the conversation as resolved because it's `config.cudaSupport` now.**
