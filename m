From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: switch to finalAttrs pattern #1
Date: Sun, 18 Jan 2026 19:59:31 +0000
Message-ID: <481410.rc2702684726@nixpkgs.nixlore.dev>
In-Reply-To: <481410.r3675736589@nixpkgs.nixlore.dev>
References: <481410@nixpkgs.nixlore.dev> <481410.r3675736589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481410#discussion_r2702684726
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/aml/package.nix b/pkgs/by-name/am/aml/package.nix
> @@ -26,10 +26,10 @@ stdenv.mkDerivation rec {
>  
>    meta = {
>      description = "Another main loop";
> -    inherit (src.meta) homepage;
> +    inherit (finalAttrs.src.meta) homepage;

The `inherit (finalAttrs.src.meta) homepage;` syntax is incorrect. The `src` attribute after fetchFromGitHub evaluation is a store path, not an attribute set with a `.meta` field. The original code likely used a different pattern. This should either define the homepage directly or use a different approach to access it.
