From: "karaolidis" <karaolidis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: expose frontend, add updateScript; 28.3.0 -> 28.4.0
Date: Mon, 16 Nov 2026 12:23:34 +0000
Message-ID: <588977.rc4585661684@nixpkgs.nixlore.dev>
In-Reply-To: <588977.rc4585562216@nixpkgs.nixlore.dev>
References: <588977@nixpkgs.nixlore.dev> <588977.rc4585562216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588977#discussion_r4585661684
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
> @@ -114,13 +83,49 @@ buildGo127Module (finalAttrs: {
>    '';
>  
>    passthru = {
> +    frontend = stdenv.mkDerivation (finalFrontendAttrs: {

The point is to make `frontend` overridable via `overrideAttrs`, and a `let` + `inherit` would expose an attr that doesn't affect the build. 
The old `let` also took `src`/`version` from top-level gitea, so `src` overrides never reached the frontend. 
Same pattern as lidarr (#581035) and ~29 others using `finalAttrs.passthru.frontend`.
