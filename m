From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: Allow disallowed attrs to depend on other disallowed attrs
Date: Tue, 30 Jun 2026 14:10:02 +0000
Message-ID: <537051.rc3499375198@nixpkgs.nixlore.dev>
In-Reply-To: <537051.patch.bf80cf0f2e8d@nixpkgs.nixlore.dev>
References: <537051@nixpkgs.nixlore.dev> <537051.patch.bf80cf0f2e8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537051#discussion_r3499375198
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -190,29 +185,61 @@ let
> [...]
> +        # The first eval evaluates only attributes that are not disallowed for internal Nixpkgs use, ensuring that they don't depend on disallowed attributes
> +        # Because the first eval doesn't evaluate the disallowed attributes themselves, but we still want to check that they don't fail evaluation, we evaluate them separately in a second eval
> +        # The reason we need two evals is because we want disallowed attributes to be able to depend on other disallowed attributes, which inherently needs a separate Nixpkgs instantiation
> +        # And while we could interleave that instantiation into a single eval, that would ~double memory usage for all chunks, while doing it separately doesn't
> +        echo "Evaluating the internally allowed attributes"
> +        chunkedEval "$chunkOutputDirs"/allowed ${preEvalFile}
> +        echo "Evaluating the internally disallowed attributes"
> +        chunkedEval "$chunkOutputDirs"/disallowed "$disallowedAttributesPreEvalFile"

@MattSturgeon This should explain your question in https://github.com/NixOS/nixpkgs/pull/537051#discussion_r3499271106
