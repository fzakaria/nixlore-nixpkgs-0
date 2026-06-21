From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy-language-server: init at 0.9.0
Date: Sun, 21 Jun 2026 13:32:53 +0000
Message-ID: <523679.rc3448495396@nixpkgs.nixlore.dev>
In-Reply-To: <523679.patch.6c274a62bed5@nixpkgs.nixlore.dev>
References: <523679@nixpkgs.nixlore.dev> <523679.patch.6c274a62bed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523679#discussion_r3448495396
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-language-server/package.nix b/pkgs/by-name/sm/smithy-language-server/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  gradleBuildTask = "installDist";
> +
> +  # NOTE: in 0.9.0, test ProjectLoaderTest.loadsProjectWithMavenDep() is failing.
> +  # Once the test is fixed, checking should be re-enabled.
> +  # doCheck = true;
> +
> +  mitmCache = gradle.fetchDeps {
> +    inherit (finalAttrs) pname;

P.S. Interpolating `pname` is fine here, but not on the other sections of the derivation.
