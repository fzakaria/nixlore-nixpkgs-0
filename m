From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] labgrid.coordinator.service: Provide the service
Date: Wed, 04 Mar 2026 00:47:54 +0000
Message-ID: <492469.rc2881222655@nixpkgs.nixlore.dev>
In-Reply-To: <492469.patch.ad603b16de0a@nixpkgs.nixlore.dev>
References: <492469@nixpkgs.nixlore.dev> <492469.patch.ad603b16de0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492469#discussion_r2881222655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/labgrid.nix b/nixos/tests/labgrid.nix
> @@ -0,0 +1,66 @@
> [...]
> +          # Give the coordinator enough time to persist place creation
> +          coordinator.sleep(20)
> +
> +      with subtest("Test coordinator persistence"):
> +          coordinator.shutdown()
> +          coordinator.start()
> +          coordinator.wait_for_unit("labgrid-coordinator.service")
> +          coordinator.wait_for_open_port(${toString 20408})

```suggestion
          coordinator.wait_for_open_port(20408)
```
