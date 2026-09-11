From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] civetweb: add configurable build flags, use versionCheckHook at installCheckPhase
Date: Fri, 11 Sep 2026 08:03:31 +0000
Message-ID: <561959.rc3987098844@nixpkgs.nixlore.dev>
In-Reply-To: <561959.rc3984281659@nixpkgs.nixlore.dev>
References: <561959@nixpkgs.nixlore.dev> <561959.rc3984281659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561959#discussion_r3987098844
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/civetweb/package.nix b/pkgs/by-name/ci/civetweb/package.nix
> @@ -4,6 +4,12 @@
>    fetchFromGitHub,
>    fetchpatch,
>    cmake,
> +  zlib,
> +  versionCheckHook,
> +
> +  withZlib ? false,

These options are independent of each other. Upstream, they are off by default and must be explicitly enabled (as mimicked here). I see it's a common pattern in other packages to have multiple `with...` options. Do you propose something else?
