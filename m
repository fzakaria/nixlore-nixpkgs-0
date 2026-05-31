From: "andrew-field" <andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: 1.11.0 -> 1.15.0
Date: Sun, 31 May 2026 08:14:30 +0000
Message-ID: <510296.rc3329910502@nixpkgs.nixlore.dev>
In-Reply-To: <510296.rc3298410831@nixpkgs.nixlore.dev>
References: <510296@nixpkgs.nixlore.dev> <510296.rc3298410831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510296#discussion_r3329910502
X-GitHub-Login: andrew-field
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

They are just simple integration tests to test the version injection and basic function, the documentation says to add them.
