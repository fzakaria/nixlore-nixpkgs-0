From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Sat, 20 Sep 2025 14:44:56 +0000
Message-ID: <444603.rc2365652662@nixpkgs.nixlore.dev>
In-Reply-To: <444603.rc2365634607@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev> <444603.rc2365634607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#discussion_r2365652662
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix b/pkgs/applications/networking/instant-messengers/linphone/mk-linphone-derivation/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      src = fetchFromGitLab {
> +        domain = "gitlab.linphone.org";
> +        owner = "public";
> +        group = "BC";
> +        repo = "linphone-sdk";
> +        rev = linphoneVersion;
> +        hash = linphone-sdk-hash;
> +        fetchSubmodules = true;

Newer versions of Linphone (6.0.0 and up) and its SDK have the packages included directly in the monorepo itself, so using `fetchSubmodules` will not be necessary at that point anyway. I figured that, for now, it will be a decent intermediate solution until Linphone 6.0.0 is released (currently in its RC phase).

However, given that 6.0.0 means Qt6, there will have to be at least a medium amount of effort involved from my part anyway, so it wouldn't even save much time to leave it like this.

So I'd say in this case I would just go with whatever you think makes more sense, given all the information.
