From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] fetchFromGitProvider: init from fetchFromGitHub's implementation
Date: Mon, 15 Jun 2026 15:11:35 +0000
Message-ID: <531707.rc3414537423@nixpkgs.nixlore.dev>
In-Reply-To: <531707.rc3413793211@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev> <531707.rc3413793211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707#discussion_r3414537423
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -1,227 +1,114 @@
> [...]
> -    tag ? null,
> -    rev ? null,
> -    functionName ? "fetchFromGitHub",
> -    # TODO(@ShamrockLee): Add back after reconstruction with lib.extendMkDerivation
> -    # name ? repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) "github",
> -    private ? false,
> -    githubBase ? "github.com",
> -    varPrefix ? null,

I see. But does that include the API URL `"https://${domain}/api/v3/repos/${owner}/${repo}/tarball/${revWithTag}"`? That `api/v3` sounds like some GitHub-specific stuff.

https://github.com/NixOS/nixpkgs/blob/f673ff6938627334e95a146753175e583ac3b8e1/pkgs/build-support/fetchgithub/default.nix#L185-L195
