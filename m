From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: enable tests on Linux
Date: Fri, 30 Oct 2026 01:46:40 +0000
Message-ID: <580772.rc4419694179@nixpkgs.nixlore.dev>
In-Reply-To: <580772.patch.1526c4519221@nixpkgs.nixlore.dev>
References: <580772@nixpkgs.nixlore.dev> <580772.patch.1526c4519221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580772#discussion_r4419694179
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -210,13 +239,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      NIX_CFLAGS_LINK = "-fuse-ld=${lib.getExe' lld "ld64.lld"}";
>    };
>  
> -  # NOTE: part of the test suite requires access to networking, local shells,
> -  # apple system configuration, etc. since this is a very fast moving target
> -  # (for now), with releases happening every other day, constantly figuring out
> -  # which tests need to be skipped, or finding workarounds, was too burdensome,
> -  # and in practice not adding any real value. this decision may be reversed in

About the value: it confirms that the package works, and it allows those of us who heavily patch their harness to be sure that our patches are not breaking it. So I think it's valuable - and the amount of work needed to make it pass is not huge. If you need help in the future maintaining tests here, let me know.
