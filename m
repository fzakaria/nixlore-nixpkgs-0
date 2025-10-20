From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Mon, 20 Oct 2025 21:45:37 +0000
Message-ID: <453976.rc2446207578@nixpkgs.nixlore.dev>
In-Reply-To: <453976.rc2446119170@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.rc2446119170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2446207578
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lb-matching-tools/default.nix b/pkgs/development/python-modules/lb-matching-tools/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  dependencies = [ regex ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "lb_matching_tools" ];
> +
> +  passthru.updateScript = nix-update-script { };

Imagine that all the packages in Nixpkgs had an update script by default. Do you think it would be better, then, to be explicit when implicit updates are the expected behavior? In this scenario, it makes more sense to do it when the default script isn't enough, else we're just being redundant.

To be fair, I've only learned about this a couple of months ago, but apparently this has been [the case for a long time](https://github.com/NixOS/nixpkgs/commit/74d0b82f29cbc82e2a35e5a684a947f067851f70), now. I also think it would be nice if we started doing this for more builders, and eventually have update scripts be turned on by default across all packages, but alas.

Till then, I suppose it doesn't matter as long as things are up to date.
