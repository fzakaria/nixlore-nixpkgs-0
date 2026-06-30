From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: Allow disallowed attrs to depend on other disallowed attrs
Date: Tue, 30 Jun 2026 14:14:31 +0000
Message-ID: <537051.rc3499408119@nixpkgs.nixlore.dev>
In-Reply-To: <537051.rc3499072443@nixpkgs.nixlore.dev>
References: <537051@nixpkgs.nixlore.dev> <537051.rc3499072443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537051#discussion_r3499408119
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -121,12 +122,12 @@ let
> [...]
> -          --arg preEvalFile "${preEvalFile}" \
> +          --arg preEvalFile "$preEvalFile" \
>            --arg systems "[ \"$system\" ]" \
>            --arg includeBroken ${lib.boolToString includeBroken} \
>            --argstr extraNixpkgsConfigJson ${lib.escapeShellArg (builtins.toJSON extraNixpkgsConfig)} \
>            -I ${nixpkgs} \
> -          -I ${preEvalFile} \
> +          -I $preEvalFile \

Good catch, fixed!

The `preEvalFile=$5` arguably confusingly doesn't need quotes: https://stackoverflow.com/questions/3958681/quoting-vs-not-quoting-the-variable-on-the-rhs-of-a-variable-assignment
