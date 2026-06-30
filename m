From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: Allow disallowed attrs to depend on other disallowed attrs
Date: Tue, 30 Jun 2026 13:27:19 +0000
Message-ID: <537051.rc3499072443@nixpkgs.nixlore.dev>
In-Reply-To: <537051.patch.bf80cf0f2e8d@nixpkgs.nixlore.dev>
References: <537051@nixpkgs.nixlore.dev> <537051.patch.bf80cf0f2e8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537051#discussion_r3499072443
X-GitHub-Login: MattSturgeon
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

Let's keep shellcheck happy:
```suggestion
          -I "$preEvalFile" \
```

(although, I suppose `preEvalFile=$5` would've already caused problems if `$5` has whitespace or other shell-syntax?)
