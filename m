From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modular-services: allow running as user-level systemd services
Date: Sat, 05 Dec 2026 21:36:06 +0000
Message-ID: <524517.rc4813455640@nixpkgs.nixlore.dev>
In-Reply-To: <524517.r6206158897@nixpkgs.nixlore.dev>
References: <524517@nixpkgs.nixlore.dev> <524517.r6206158897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524517#discussion_r4813455640
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/user/default.nix b/nixos/modules/system/service/systemd/user/default.nix
> @@ -0,0 +1,208 @@
> [...]
> +  dash =
> +    before: after:
> +    if after == "" then
> +      before
> +    else if before == "" then
> +      after
> +    else
> +      "${before}-${after}";

Thoughts, no action needed:
We should DRY this at some point, but not sure where or how yet.
Vaguely related to the `absoluteServicePath` from https://github.com/NixOS/nixpkgs/pull/579760 as well.
