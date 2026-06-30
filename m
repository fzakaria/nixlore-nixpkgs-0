From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: Allow disallowed attrs to depend on other disallowed attrs
Date: Tue, 30 Jun 2026 23:13:42 +0000
Message-ID: <537051.rc3502339161@nixpkgs.nixlore.dev>
In-Reply-To: <537051.patch.bf80cf0f2e8d@nixpkgs.nixlore.dev>
References: <537051@nixpkgs.nixlore.dev> <537051.patch.bf80cf0f2e8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537051#discussion_r3502339161
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -190,29 +185,61 @@ let
> [...]
> +            # A final incomplete chunk would mess up the stats, don't include it
> +            rm "$chunkOutputDir"/stats/"$seq_end"
> +          fi
> +        }
> +
> +        chunkOutputDirs=$(mktemp -d)
> +
> +        # Preparation for the second eval

Something about my brain reads "prep for second eval" and assumes the "first eval" has already happened. I spent longer than I should admit scrolling _up_ looking for an earlier usage of `chunkedEval` 😁 

Thinking about it, it's kinda arbitrary which eval is first and which is second. Maybe we can give them more semantic names, like "allowed eval" and "disallowed eval" or "normal eval" and "problems eval" or something?

We already kinda do this in the debug echos:
```bash
echo "Evaluating the internally allowed attributes"
echo "Evaluating the internally disallowed attributes"
```

I think it'd also help if we had a better name for "the file passed to `chunkedEval`; we currently call it `preEvalFile` because historically it has come from the `preEval` derivation, but `disallowedAttributesPreEvalFile` is subtly breaking that axiom. I don't have a better suggestion though 🤷🏻
