From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: switch to finalAttrs pattern #1
Date: Sun, 18 Jan 2026 19:59:31 +0000
Message-ID: <481410.rc2702684723@nixpkgs.nixlore.dev>
In-Reply-To: <481410.r3675736589@nixpkgs.nixlore.dev>
References: <481410@nixpkgs.nixlore.dev> <481410.r3675736589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481410#discussion_r2702684723
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansilove/package.nix b/pkgs/by-name/an/ansilove/package.nix
> @@ -26,10 +26,10 @@ stdenv.mkDerivation rec {
>    meta = {
>      description = "ANSI and ASCII art to PNG converter in C";
>      homepage = "https://github.com/ansilove/ansilove";
> -    changelog = "https://github.com/ansilove/ansilove/blob/${src.rev}/ChangeLog";
> +    changelog = "https://github.com/ansilove/ansilove/blob/${finalAttrs.src.tag}/ChangeLog";

The changelog URL references `finalAttrs.src.tag` but `src` is a fetchFromGitHub result which doesn't have a `.tag` attribute in the resulting derivation. The tag is only used as an argument to fetchFromGitHub. This should use `finalAttrs.version` instead, or reference the tag value directly.
