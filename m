From: "prauscher" <prauscher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Tue, 18 Aug 2026 16:04:02 +0000
Message-ID: <470684.rc3805812768@nixpkgs.nixlore.dev>
In-Reply-To: <470684.rc3804045881@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev> <470684.rc3804045881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#discussion_r3805812768
X-GitHub-Login: prauscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtl_wmbus/package.nix b/pkgs/by-name/rt/rtl_wmbus/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  version = "1.1.0";
> +  src = fetchFromGitHub {
> +    owner = "xaelsouth";
> +    repo = "rtl-wmbus";
> +    tag = "${finalAttrs.version}";
> +    hash = "sha256-T8cYRkj7w4nAtcPvDkpPTwbDPXUr1qYZtyDtTjHWDMA=";
> +
> +    # need to fetch revision from git

No, `TAG` contains the version-Tag (e.g. 1.1.0), while `COMMIT_HASH` contains the Git-Commit-Hash, which is no longer available after removing `.git`, so we need to "hardcode" the Commit-Hash before removing `.git`.
