From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activitywatch: 0.13.2 -> 0.14.2
Date: Tue, 10 Nov 2026 21:37:17 +0000
Message-ID: <578526.rc4530841331@nixpkgs.nixlore.dev>
In-Reply-To: <578526.rc4430675275@nixpkgs.nixlore.dev>
References: <578526@nixpkgs.nixlore.dev> <578526.rc4430675275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578526#discussion_r4530841331
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
> @@ -115,7 +133,10 @@ rec {
>      dontWrapQtApps = true;
>  
>      makeWrapperArgs = [
> -      "--suffix PATH : ${lib.makeBinPath [ xdg-utils ]}"
> +      "--suffix"
> +      "PATH"
> +      ":"
> +      "${lib.makeBinPath [ xdg-utils ]}"

yeah it looks weird, with structuredAttrs each arg has to be its own element and nixfmt puts them on separate lines. it got changed on master in the treewide #575801 anyway
