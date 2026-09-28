From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Mon, 28 Sep 2026 07:27:46 +0000
Message-ID: <544993.rc4119573127@nixpkgs.nixlore.dev>
In-Reply-To: <544993.patch.78d12f54ec83@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.patch.78d12f54ec83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4119573127
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide-server/default.nix b/pkgs/development/rocq-modules/rocqide-server/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +      || rocq-core.version == "dev"
> +    then
> +      {
> +        # Don't use a hash since we can't pin a particular commit if we choose
> +        # to build the upstream `master` branch of Rocq.
> +        version = "dev"; # Same behavior as in rocq-core
> +        src = (rocq-core.override { version = "master"; }).src;
> +      }

That may work in coq-nix-toolbox CI that only test released versions and master but that's very wrong. Users of the toolbox may need to override version to any arbitrary git ref, not just master. It would also be good to avoid any kind of `rocq-core.override`, that's asking for troubles. Users know what they did if they overrided rocq-core to some non released ref and should also override rocqide-server accordingly.
