From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.atopile: fix build with pygls v2
Date: Tue, 06 Jan 2026 14:19:27 +0000
Message-ID: <477400.rc2665081804@nixpkgs.nixlore.dev>
In-Reply-To: <477400.rc2664414670@nixpkgs.nixlore.dev>
References: <477400@nixpkgs.nixlore.dev> <477400.rc2664414670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477400#discussion_r2665081804
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
> @@ -75,6 +76,14 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-SB6D1738t3kQJI+V9ClVsByHm6BsLl078N/wDAHJE6E=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "migrate-to-pygls-v2.patch";
> +      url = "https://github.com/atopile/atopile/pull/1533.patch";

Either is fine (once the PR is merged, as in this case). Let's not quibble over trivial details.

Technically, even referencing specific commits is not guaranteed to be stable _if_ there is a gc risk. In practice, GitHub _almost never_ does gc, but if it does then it is possible an old commit from a rebased PR will be deleted.

---

> When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing **open pull requests** will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches
