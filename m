From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Sun, 16 Aug 2026 22:09:57 +0000
Message-ID: <550073.rc3792938946@nixpkgs.nixlore.dev>
In-Reply-To: <550073.rc3792684100@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev> <550073.rc3792684100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#discussion_r3792938946
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
> @@ -0,0 +1,975 @@
> [...]
> +          community = {
> +            /*
> +              name = "community";
> +              src = callPackage extensions/community/fetchFromGitHub.nix { };
> +              deps = with finalAttrs.passthru.extensions; [
> +                social
> +              ];
> +            */

Currently the attribute name must remain because they're used below (`finalAttrs.passthru.extensions`) to remove `rust_precompiled` from some extensions used as dependencies (eg. `community`).
The attribute value is commented because last time I checked `community` as a flavour (not only as a dependency) was [not working](https://github.com/bonfire-networks/bonfire-app/issues/1737#issuecomment-3720357047).
I'll clean it.
