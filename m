From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] labgrid.coordinator.service: Provide the service
Date: Wed, 04 Mar 2026 06:57:35 +0000
Message-ID: <492469.rc2882153776@nixpkgs.nixlore.dev>
In-Reply-To: <492469.rc2881223427@nixpkgs.nixlore.dev>
References: <492469@nixpkgs.nixlore.dev> <492469.rc2881223427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492469#discussion_r2882153776
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/labgrid.nix b/nixos/tests/labgrid.nix
> @@ -0,0 +1,66 @@
> [...]
> +          client.start()
> +          out = client.succeed("labgrid-client resources")
> +
> +      with subtest("Create place"):
> +          client.succeed("labgrid-client -p testplace create")
> +          out = client.succeed("labgrid-client places")
> +          assert_contains(out, "testplace")
> +          # Give the coordinator enough time to persist place creation

Maybe we need to get rid of this test in CI then.
The labgrid-coordinator appears to be saving asynchronously and only once per 15 seconds.

We can wait for the file to contain testplace instead.
