From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.36.3 -> 1.37.0
Date: Thu, 27 Aug 2026 11:25:00 +0000
Message-ID: <556989.rc3871245405@nixpkgs.nixlore.dev>
In-Reply-To: <556989.rc3870903582@nixpkgs.nixlore.dev>
References: <556989@nixpkgs.nixlore.dev> <556989.rc3870903582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556989#discussion_r3871245405
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kubernetes/base.nix b/nixos/tests/kubernetes/base.nix
> @@ -84,7 +84,6 @@ let
>                # https://kubernetes.io/docs/reference/command-line-tools-reference/feature-gates/
>                featureGates = {
>                  AllowParsingUserUIDFromCertAuth = true;
> -                ClusterTrustBundle = false;

Added `ContextualLogging = false` as the negative test case. It's Beta (default=true) since 1.30 and disabling it only affects contextual logger propagation (falls back to the global logger), so it won't break cluster functionality. This restores both positive and negative feature gate coverage.
