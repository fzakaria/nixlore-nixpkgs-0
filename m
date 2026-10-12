From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use services.paperless.group option
Date: Mon, 12 Oct 2026 13:53:47 +0000
Message-ID: <570679.rc4248800425@nixpkgs.nixlore.dev>
In-Reply-To: <570679.rc4190288708@nixpkgs.nixlore.dev>
References: <570679@nixpkgs.nixlore.dev> <570679.rc4190288708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570679#discussion_r4248800425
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

> If the user is not created by the module, there is no guarantee that said user is a member of the redis group. 
> This is the case for my use case with kanidm-unixd or even more traditional cases of a manually created user.

Manually creating the users is ofc not supported and I also do not think that using an authentication service for such a case is a good idea or something module developers should care a lot about in all modules. We are duplicating things now for use cases that are very rare.

> The only reason I can think of is that paperless-manage wouldn't pick up SupplementaryGroups

Yeah, exactly.

---

To make it short: I do not think that is a problem of the paperless module and I do not like adding that fix to it.
