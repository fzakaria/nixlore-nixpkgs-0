From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] labgrid.coordinator.service: Provide the service
Date: Wed, 04 Mar 2026 00:48:11 +0000
Message-ID: <492469.rc2881223427@nixpkgs.nixlore.dev>
In-Reply-To: <492469.patch.ad603b16de0a@nixpkgs.nixlore.dev>
References: <492469@nixpkgs.nixlore.dev> <492469.patch.ad603b16de0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492469#discussion_r2881223427
X-GitHub-Login: SuperSandro2000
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

Please poll a port. Hydra is under load and this might not be enough there.
