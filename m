From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.markitdown: 0.1.4 -> 0.1.6, fix passthru.updateScript
Date: Fri, 29 May 2026 18:23:49 +0000
Message-ID: <525661.rc3326193523@nixpkgs.nixlore.dev>
In-Reply-To: <525661.patch.aff8c2ae2976@nixpkgs.nixlore.dev>
References: <525661@nixpkgs.nixlore.dev> <525661.patch.aff8c2ae2976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525661#discussion_r3326193523
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markitdown/default.nix b/pkgs/development/python-modules/markitdown/default.nix
> @@ -98,6 +98,17 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    # Require the optional [az-content-understanding] extra, which pulls in
> +    # azure-ai-contentunderstanding (>=1.2.0b1) for the to_llm_input() helper.
> +    # That beta SDK is not packaged in nixpkgs, so converters/_cu_converter.py
> +    # falls back to stub classes (its single try-import block fails on the
> +    # first line). These two tests patch _dependency_exc_info=None to bypass
> +    # the MissingDependencyException guard and then instantiate the converter,
> +    # hitting `UserAgentPolicy(user_agent=...)` on the stub:
> +    # "TypeError: UserAgentPolicy() takes no arguments".

This comment is very verbose. Can we make the problematic chains and this comment shorter by bumping some dependencies?
