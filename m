From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: mark as broken on darwin
Date: Fri, 08 Aug 2025 13:40:07 +0000
Message-ID: <432007.rc2263014530@nixpkgs.nixlore.dev>
In-Reply-To: <432007.patch.cbb7f7a46a1c@nixpkgs.nixlore.dev>
References: <432007@nixpkgs.nixlore.dev> <432007.patch.cbb7f7a46a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432007#discussion_r2263014530
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -251,6 +251,7 @@ goBuild (finalAttrs: {
>      changelog = "https://github.com/ollama/ollama/releases/tag/v${finalAttrs.version}";
>      license = licenses.mit;
>      platforms = if (rocmRequested || cudaRequested) then platforms.linux else platforms.unix;
> +    broken = stdenv.hostPlatform.isDarwin; # TODO: Remove after upstream issue is fixed, see issue #431464 and comments.

Always prefer adding the comment before the line, not inline.
