From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/services: expose portable service lib as `lib.services`
Date: Fri, 07 Aug 2026 16:28:44 +0000
Message-ID: <507052.rc3737243699@nixpkgs.nixlore.dev>
In-Reply-To: <507052.patch.e5e85e40ede8@nixpkgs.nixlore.dev>
References: <507052@nixpkgs.nixlore.dev> <507052.patch.e5e85e40ede8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507052#discussion_r3737243699
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/lib.nix b/lib/services/lib.nix
> @@ -103,17 +95,14 @@ rec {
>    */
>    configure =
>      {
> -      serviceManagerPkgs,
> +      baseModules ? [ ],

I think we should make it overridable, but perhaps not change the default?
Telling `lib` about `lib/` seems a bit redundant, and the change could break existing callers.

```suggestion
      baseModules ? [ ./service.nix ],
```
