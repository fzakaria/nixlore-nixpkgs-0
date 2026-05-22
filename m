From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add simple-container, nixos/release{,-small}: add nixosTests.simple-container
Date: Fri, 22 May 2026 08:41:35 +0000
Message-ID: <522886.rc3287094133@nixpkgs.nixlore.dev>
In-Reply-To: <522886.rc3285395646@nixpkgs.nixlore.dev>
References: <522886@nixpkgs.nixlore.dev> <522886.rc3285395646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522886#discussion_r3287094133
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

Could you add the `machine.shutdown()` back? If https://github.com/NixOS/nixpkgs/pull/522954 doesn't land first, feel free to cherry-pick commits from there to make it work.
