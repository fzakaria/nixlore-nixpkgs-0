From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apko: 0.29.3 -> 0.29.7
Date: Thu, 17 Jul 2025 13:47:35 +0000
Message-ID: <426026.rc2213401122@nixpkgs.nixlore.dev>
In-Reply-To: <426026.patch.f92d733391e5@nixpkgs.nixlore.dev>
References: <426026@nixpkgs.nixlore.dev> <426026.patch.f92d733391e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426026#discussion_r2213401122
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
> @@ -1,23 +1,23 @@
>  {
>    lib,
>    stdenv,
> -  buildGoModule,
> +  buildGo125Module,

From your opening comment:

> Build requires go 1.25.

That's not true it wants 1.24.5+, not go 1.25.
Go 1.25 is still in the release-candidate phase and not fully released yet.
But you are right in that using Go 1.25 does also solve this constraint. 

Just for reference, the actual error message looks like the following:

```
go: chainguard.dev/sdk@v0.1.36 requires go >= 1.24.5 (running go 1.24.4; GOTOOLCHAIN=local)
```

or

```
Building subPackage .
go: go.mod requires go >= 1.24.5 (running go 1.24.4; GOTOOLCHAIN=local)
```

It requires 1.24.5 and nixpkgs master is still on 1.24.4.
1.24.5 will land in master as part of the current staging-next #425387.

How do you feel about waiting a week for the current staging cycle to end?
I feel like jumping on 1.25rc2 for this might not be worth it and could come back to bite us.
