From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 2.4.3 -> 2.4.6; nixos/clash-verge: add group option
Date: Sun, 08 Feb 2026 04:23:13 +0000
Message-ID: <486142.rc2778527601@nixpkgs.nixlore.dev>
In-Reply-To: <486142.rc2778455117@nixpkgs.nixlore.dev>
References: <486142@nixpkgs.nixlore.dev> <486142.rc2778455117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486142#discussion_r2778527601
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/service.nix b/pkgs/by-name/cl/clash-verge-rev/service.nix
> @@ -7,25 +7,25 @@
> [...]
> -      --replace-fail "/tmp/verge/clash-verge-service-test.sock" "$sourceRoot/clash-verge-service-test.sock"
> -    substituteInPlace tests/test_start_permissions.rs \
> -      --replace-fail "owner_perm | group_perm | other_perm" "0o0755"
> +    # set socket path for service
> +    sed -i "/not(feature = \"test\")))]/{n;s|/tmp/verge/clash-verge-service.sock|/run/clash-verge-rev/service.sock|}" src/lib.rs
> +    # don't setgid on directory
> +    substituteInPlace src/core/server.rs \
> +      --replace-fail "from_mode(0o2770)" "from_mode(0o770)"

Sure
