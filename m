From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use services.paperless.group option
Date: Tue, 06 Oct 2026 19:42:01 +0000
Message-ID: <570679.rc4199718868@nixpkgs.nixlore.dev>
In-Reply-To: <570679.rc4190288708@nixpkgs.nixlore.dev>
References: <570679@nixpkgs.nixlore.dev> <570679.rc4190288708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570679#discussion_r4199718868
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -117,6 +117,9 @@ let
>      RestrictNamespaces = true;
>      RestrictRealtime = true;
>      RestrictSUIDSGID = true;
> +    User = cfg.user;
> +    Group = cfg.group;
> +    SupplementaryGroups = lib.optional enableRedis redisServer.group;

This is more for insurance. If the user is not created by the module, there is no guarantee that said user is a member of the redis group. This is the case for my use case with kanidm-unixd or even more traditional cases of a manually created user. This exact use case is why `SupplementaryGroups` is a thing; I don't see why it should be avoided. The only reason I can think of is that `paperless-manage` wouldn't pick up `SupplementaryGroups`, but I think that's a separate issue
