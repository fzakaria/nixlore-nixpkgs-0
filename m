From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchnextcloudapp: allow convenient filtering in allowNonSourcePredicate
Date: Thu, 20 Nov 2025 02:25:33 +0000
Message-ID: <463347.rc2544132916@nixpkgs.nixlore.dev>
In-Reply-To: <463347.patch.537ec3a93f7d@nixpkgs.nixlore.dev>
References: <463347@nixpkgs.nixlore.dev> <463347.patch.537ec3a93f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463347#discussion_r2544132916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
> @@ -28,6 +28,7 @@ applyPatches {
>    inherit patches;
>  
>    src = (if unpack then fetchzip else fetchurl) {
> +    ${if name == null then null else "name"} = name;

This breaks the default unpack action based on the file extension...
