From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add extraNixpkgsConfig argument
Date: Fri, 31 Oct 2025 12:14:21 +0000
Message-ID: <457204.rc2481216482@nixpkgs.nixlore.dev>
In-Reply-To: <457204.patch.0d5f9e66414c@nixpkgs.nixlore.dev>
References: <457204@nixpkgs.nixlore.dev> <457204.patch.0d5f9e66414c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457204#discussion_r2481216482
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -117,6 +121,7 @@ let
>            --arg attrpathFile "${attrpathFile}" \
>            --arg systems "[ \"$system\" ]" \
>            --arg includeBroken ${lib.boolToString includeBroken} \
> +          --argstr extraNixpkgsConfig "${builtins.toJSON extraNixpkgsConfig}" \

This will suffer from string escapes, better to do:

```suggestion
          --argstr extraNixpkgsConfig ${lib.escapeShellArg (builtins.toJSON extraNixpkgsConfig)} \
```

Or pass the JSON string in as an env var using `lib.toShellVars`.
