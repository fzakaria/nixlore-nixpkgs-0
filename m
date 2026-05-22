From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add simple-container, nixos/release{,-small}: add nixosTests.simple-container
Date: Fri, 22 May 2026 08:55:43 +0000
Message-ID: <522886.rc3287176102@nixpkgs.nixlore.dev>
In-Reply-To: <522886.rc3285395646@nixpkgs.nixlore.dev>
References: <522886@nixpkgs.nixlore.dev> <522886.rc3285395646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522886#discussion_r3287176102
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/simple-container.nix b/nixos/tests/simple-container.nix
> @@ -0,0 +1,11 @@
> [...]
> +  name = "simple-container";
> +
> +  containers.machine = { };
> +
> +  testScript = ''
> +    start_all()
> +    machine.wait_for_unit("multi-user.target")
> +    machine.shutdown()

Err, I didn't consider that my PR would have to go to staging. So if you want to land this PR to master without waiting a while, perhaps just leave the shutdown commented out with a link pointing to the PR that fixes it?

Or perhaps you know a better way to handle this. I don't have a ton of experience dealing with large rebuilds.
