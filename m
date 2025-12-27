From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 2.4.3 -> 2.4.4
Date: Sat, 27 Dec 2025 05:59:04 +0000
Message-ID: <472644.rc2648903172@nixpkgs.nixlore.dev>
In-Reply-To: <472644.rc2648415634@nixpkgs.nixlore.dev>
References: <472644@nixpkgs.nixlore.dev> <472644.rc2648415634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472644#discussion_r2648903172
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/service.nix b/pkgs/by-name/cl/clash-verge-rev/service.nix
> @@ -7,25 +7,24 @@
> [...]
>  
>    postPatch = ''
>      # set socket path for service and test respectively
> -    substituteInPlace src/lib.rs \
> -      --replace-fail "/tmp/verge/clash-verge-service.sock" "/run/clash-verge-rev/service.sock" \
> -      --replace-fail "/tmp/verge/clash-verge-service-test.sock" "$sourceRoot/clash-verge-service-test.sock"
> -    substituteInPlace tests/test_start_permissions.rs \
> -      --replace-fail "owner_perm | group_perm | other_perm" "0o0755"

The service.sock, owned by root, needs to be writable by other user, because the client running by a user need to write to the socket. Actually the substituted permission in the test doesn't block 0o0777 socket, because `asserteq!(permissions.mode()&0o0755u32, 0o0755u32)` won't panic.

However, after further investigation, the only authentication seems to be a magic string in the http header(they use http over the socket), which is in the source code. So any client who acts as clash-verge-rev can send requests to the service😅Don't know whether it is a security problem.
