From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: 1.11.0 -> 1.15.0
Date: Mon, 25 May 2026 13:28:42 +0000
Message-ID: <510296.rc3298410831@nixpkgs.nixlore.dev>
In-Reply-To: <510296.patch.f983beed685b@nixpkgs.nixlore.dev>
References: <510296@nixpkgs.nixlore.dev> <510296.patch.f983beed685b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510296#discussion_r3298410831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/revive/package.nix b/pkgs/by-name/re/revive/package.nix
> @@ -1,58 +1,73 @@
> [...]
> -  # ldflags based on metadata from git and source
> -  preBuild = ''
> -    ldflags+=" -X github.com/mgechev/revive/cli.commit=$(cat COMMIT)"
> -    ldflags+=" -X 'github.com/mgechev/revive/cli.date=$(cat DATE)'"
> -  '';
> +  passthru.tests = {
> +    version = testers.testVersion { package = revive; };
> +    simple-execution = testers.runCommand {

Are the go tests of revive not enough? What else are we testing here? What kind of error would this catch in addition?
