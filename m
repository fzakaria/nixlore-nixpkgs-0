From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silo: init at 2026-06-18T00-00-00Z
Date: Wed, 10 Jun 2026 23:37:17 +0000
Message-ID: <525650.rc3392266400@nixpkgs.nixlore.dev>
In-Reply-To: <525650.rc3383915035@nixpkgs.nixlore.dev>
References: <525650@nixpkgs.nixlore.dev> <525650.rc3383915035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525650#discussion_r3392266400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silo/package.nix b/pkgs/by-name/si/silo/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +      "-X ${t}.Version=${versionToTimestamp finalAttrs.version}"
> +      "-X ${t}.ReleaseTag=RELEASE.${finalAttrs.version}"
> +      "-X ${t}.CommitID=${finalAttrs.src.rev}"
> +      "-X ${t}.CopyrightYear=${versionToYear finalAttrs.version}"
> +    ];
> +
> +  postInstall = ''
> +    mv "$out/bin/minio" "$out/bin/silo"

Upstream did not even rename the go package, so we should probably keep the original name for compability.
