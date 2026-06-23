From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Tue, 23 Jun 2026 20:59:06 +0000
Message-ID: <533376.rc3462895688@nixpkgs.nixlore.dev>
In-Reply-To: <533376.rc3462634649@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev> <533376.rc3462634649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#discussion_r3462895688
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/pre-eval.nix b/ci/eval/pre-eval.nix
> @@ -0,0 +1,128 @@
> [...]
> +  attrPathsDisallowedForInternalUse = lib.pipe list [
> +    (lib.map (
> +      attrs:
> +      attrs
> +      // {
> +        problematicProblems = builtins.tryEval (
> +          lib.filterAttrs (name: problem: disallowNixpkgsInternalUseKinds ? ${problem.kind}) (
> +            attrs.value.meta.problems or { }

It is actually using `completeMetaProblems` underneath. That function is used to create the output value of `meta.problems` ;)
