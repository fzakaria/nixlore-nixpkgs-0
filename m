From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.12.0 -> 2.13.0
Date: Sat, 07 Nov 2026 00:08:30 +0000
Message-ID: <583128.rc4498955704@nixpkgs.nixlore.dev>
In-Reply-To: <583128.r5808718480@nixpkgs.nixlore.dev>
References: <583128@nixpkgs.nixlore.dev> <583128.r5808718480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583128#discussion_r4498955704
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/aurral.nix b/nixos/tests/aurral.nix
> @@ -25,5 +25,20 @@
>      machine.wait_for_open_port(3001)
>  
>      machine.succeed('curl --fail http://localhost:3001/api/health')
> +
> +    with subtest("Restarts after a restore-style shutdown"):

These subtests validate systemd behavior, which we should probably not do here. A aurral specific scenario would be restoring a backup and confirming that it worked - by confirming that after restore we can see the backed up state.

That would be an improvement for the actual application coverage. But it would require more work. Not sure you want to do it. I would be ok if we don't add any subtests here. (But if we do, let's test more than just the fact that SIGTERM terminates the app, which seems obvious.)
