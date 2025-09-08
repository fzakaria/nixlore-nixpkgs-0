From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Mon, 08 Sep 2025 06:13:04 +0000
Message-ID: <431612.rc2329233409@nixpkgs.nixlore.dev>
In-Reply-To: <431612.rc2261289785@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev> <431612.rc2261289785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#discussion_r2329233409
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
> @@ -17,9 +17,12 @@
>    withParmetis ? false, # default to false due to unfree license
>    withPtScotch ? mpiSupport,
>  }:
> +
> +assert mpiSupport -> !stdenv.hostPlatform.isMusl;

@LordGrimmaul are you still working on this pull request. I think reducing the closure size of scotch and it's downstream packages is a good point. However, we have some arguments about the static build that blocks this pr. Can we go first with making withPtScotch optional in scotch and set if default to false. If you are not against, I will open a seperate pr resolving this.
