From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 06 Apr 2026 16:59:42 +0000
Message-ID: <494870.rc3040586210@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.1dbdc9514710@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.1dbdc9514710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3040586210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/repository-service.nix b/nixos/modules/services/backup/kopia/repository-service.nix
> @@ -0,0 +1,649 @@
> [...]
> +              })
> +              (helpers.mkMutualExclusionAssertion {
> +                inherit name;
> +                optionA = "repository.s3.sessionToken";
> +                optionB = "repository.s3.sessionTokenFile";
> +                valueA = s3.sessionToken;
> +                valueB = s3.sessionTokenFile;
> +              })

Writing this literal would make the code easier to understand
