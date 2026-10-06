From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use services.paperless.group option
Date: Tue, 06 Oct 2026 11:16:42 +0000
Message-ID: <570679.rc4194595091@nixpkgs.nixlore.dev>
In-Reply-To: <570679.rc4190288708@nixpkgs.nixlore.dev>
References: <570679@nixpkgs.nixlore.dev> <570679.rc4190288708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570679#discussion_r4194595091
X-GitHub-Login: SuperSandro2000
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

The SupplementaryGroups is not required here and also kinda ugly, please just set it on the normal user so that it is easier to debug, but I think that was already the case.
