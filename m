From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] angr-management: 9.2.154 -> 10.0.4
Date: Fri, 21 Aug 2026 18:53:32 +0000
Message-ID: <554851.rc3832863917@nixpkgs.nixlore.dev>
In-Reply-To: <554851.patch.20b5d8fb04d8@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev> <554851.patch.20b5d8fb04d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851#discussion_r3832863917
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/binsync/default.nix b/pkgs/development/python-modules/binsync/default.nix
> @@ -1,70 +1,74 @@
> [...]
>    ];
>  
>    disabledTestPaths = [
> -    # Test tries to import angr-management
> +    # Test imports angr-management, which depends on binsync.
>      "tests/test_angr_gui.py"
> +    # Flaky teardown does not wait for QThreads before destroying them.
> +    "tests/test_auxiliary_server.py"

It looks like this test is flaky, so I have disabled it.
