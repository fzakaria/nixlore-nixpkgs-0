From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: expose frontend, add updateScript; 28.3.0 -> 28.4.0
Date: Mon, 16 Nov 2026 12:13:38 +0000
Message-ID: <588977.rc4585562216@nixpkgs.nixlore.dev>
In-Reply-To: <588977.patch.3cf6c9eab238@nixpkgs.nixlore.dev>
References: <588977@nixpkgs.nixlore.dev> <588977.patch.3cf6c9eab238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588977#discussion_r4585562216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
> @@ -114,13 +83,49 @@ buildGo127Module (finalAttrs: {
>    '';
>  
>    passthru = {
> +    frontend = stdenv.mkDerivation (finalFrontendAttrs: {

I don't like this pattern. It does not feel right that changing passthru changes the package. Can we just inherit it here to fix the update script?
