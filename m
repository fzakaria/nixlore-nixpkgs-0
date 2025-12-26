From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 2.4.3 -> 2.4.4
Date: Fri, 26 Dec 2025 16:15:49 +0000
Message-ID: <472644.rc2648416882@nixpkgs.nixlore.dev>
In-Reply-To: <472644.patch.4fe2d38837c9@nixpkgs.nixlore.dev>
References: <472644@nixpkgs.nixlore.dev> <472644.patch.4fe2d38837c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472644#discussion_r2648416882
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/service.nix b/pkgs/by-name/cl/clash-verge-rev/service.nix
> @@ -7,25 +7,24 @@
> [...]
>      # set socket path for service and test respectively
> -    substituteInPlace src/lib.rs \
> -      --replace-fail "/tmp/verge/clash-verge-service.sock" "/run/clash-verge-rev/service.sock" \
> -      --replace-fail "/tmp/verge/clash-verge-service-test.sock" "$sourceRoot/clash-verge-service-test.sock"
> -    substituteInPlace tests/test_start_permissions.rs \
> -      --replace-fail "owner_perm | group_perm | other_perm" "0o0755"
> +    sed -i "/not(feature = \"test\")))]/{n;s|/tmp/verge/clash-verge-service.sock|/run/clash-verge-rev/service.sock|}" src/lib.rs
> +    sed -i "/feature = \"test\", unix/{n;s|/tmp/verge/clash-verge-service.sock|/build/$sourceRoot/clash-verge-service-test.sock|}" src/lib.rs

macOS have build directories under /tmp so hardcoding is not a good idea.


```suggestion
    sed -i "/feature = \"test\", unix/{n;s|/tmp/verge/clash-verge-service.sock|$PWD/clash-verge-service-test.sock|}" src/lib.rs
```
