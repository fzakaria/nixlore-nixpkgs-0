From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document systemd-nspawn test containers
Date: Wed, 14 Jan 2026 08:25:55 +0000
Message-ID: <479968.rc2689451788@nixpkgs.nixlore.dev>
In-Reply-To: <479968.r3659469833@nixpkgs.nixlore.dev>
References: <479968@nixpkgs.nixlore.dev> <479968.r3659469833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479968#discussion_r2689451788
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/test-containers.nix b/nixos/tests/test-containers.nix
> @@ -0,0 +1,82 @@
> [...]
> +    c12.wait_for_unit("network-online.target")
> +
> +    # Confirm containers in vlan 1 can talk to each other.
> +    c1.succeed("ping -c 1 c12")
> +    c12.succeed("ping -c 1 c1")
> +
> +    # Confirm containers in vlan 2 can talk to each other.
> +    # <<< c2.succeed("ping -c 1 c12")  # <<< TODO: this doesn't work because c12's "primary ip" is for vlan 1

This TODO comment and the commented-out test should either be removed or filed as a separate issue to track. Including incomplete TODOs in committed code can make it unclear what is intentional versus what needs to be fixed.
```suggestion
    # Note: c12's primary IP is on vlan 1, so we only verify reachability from c12 to c2.
```
