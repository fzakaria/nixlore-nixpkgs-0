From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use services.paperless.group option
Date: Mon, 12 Oct 2026 18:54:12 +0000
Message-ID: <570679.rc4251363127@nixpkgs.nixlore.dev>
In-Reply-To: <570679.rc4190288708@nixpkgs.nixlore.dev>
References: <570679@nixpkgs.nixlore.dev> <570679.rc4190288708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570679#discussion_r4251363127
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

> Manually creating the users is ofc not supported

I would have to disagree. The `user` option only creates the user for you if you leave it at the default, and it has been like this for several years:

https://github.com/NixOS/nixpkgs/blame/11ba2e46249017f75a8c2710bab0b11e83eb50f2/nixos/modules/services/misc/paperless.nix#L667-L679

If `cfg.user` is changed from the default and you use redis, the module breaks. This is not something that I introduced, I'm simply adding a line here to make the UX a little smoother in these cases.

> and I also do not think that using an authentication service for such a case is a good idea or something module developers should care a lot about in all modules. We are duplicating things now for use cases that are very rare.

I agree that my approach is not terribly common, but this is not the only case where the logic fails as I said above. 


> > The only reason I can think of is that paperless-manage wouldn't pick up SupplementaryGroups
>
> Yeah, exactly.

`SupplementaryGroups` doesn't replace membership; if left at the default the paperless user is still a member of the group. This is just a fallback for when that isn't the case.
In regards to the manage script, I talked with `@hexa:lossy.network` who said that the current implementation isn't ideal:

> there should be no hard dependency on a suid binary imo

I tend to agree. Regardless, I think adding `SupplementaryGroups` is a good middle ground. It supports the standard use case of changing `cfg.user`, but leaves the manage script up to the administrator to fix. In the future it would be ideal to do as `@hexa:lossy.network` suggests and use a manage script similar to that of `netbox`:

> given that paperless-ngx is another django app, I've written multiple manage.py wrappers for django apps

https://matrix.to/#/%23dev%3Anixos.org/%24NnRhqHrGQB3F1zBJdvlaurm2Q7L-OtxvRQ_0-4xY6SI

See the surrounding conversation for more info; the TL;DR is it uses `runuser` which supports `group` and `supp-group` and does not assume as many things. `netbox-manage` (and other similar wrappers) are currently in use in nixpkgs.
