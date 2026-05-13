From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossmacro: align package and module with upstream
Date: Wed, 13 May 2026 16:47:08 +0000
Message-ID: <519633.rc3236006297@nixpkgs.nixlore.dev>
In-Reply-To: <519633.rc3233315767@nixpkgs.nixlore.dev>
References: <519633@nixpkgs.nixlore.dev> <519633.rc3233315767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519633#discussion_r3236006297
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/crossmacro.nix b/nixos/modules/services/desktops/crossmacro.nix
> @@ -93,12 +93,12 @@ in
>        serviceConfig = {
>          Type = "notify";
>          User = "crossmacro";

Thanks, but I’d prefer to keep the static daemon user here.

CrossMacro uses `crossmacro` as a named service identity in its polkit policy, and the `crossmacro` group is also used separately for user authorization and socket access.
Using `DynamicUser=true` would make that setup less explicit without really simplifying the authorization model. I’d rather keep the NixOS module aligned with the upstream service layout for now.


We can revisit this later if the upstream service model changes. Thanks for the suggestion.
