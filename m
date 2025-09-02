From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multipass: patch working dir base from `/usr/local` to `/var/lib`
Date: Tue, 02 Sep 2025 11:52:36 +0000
Message-ID: <439454.rc2315847905@nixpkgs.nixlore.dev>
In-Reply-To: <439454.patch.5aa37bc5ce1e@nixpkgs.nixlore.dev>
References: <439454@nixpkgs.nixlore.dev> <439454.patch.5aa37bc5ce1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439454#discussion_r2315847905
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/multipass.nix b/nixos/tests/multipass.nix
> @@ -30,6 +30,7 @@ in
>      machine.wait_for_unit("sockets.target")
>      machine.wait_for_unit("multipass.service")
>      machine.wait_for_file("/var/lib/multipass/data/multipassd/network/multipass_subnet")
> +    machine.wait_for_file("/var/lib/multipass/config/multipassd/multipass_root_cert.pem")

This doesn't test if the file is accessible by an unprivileged user, does it?
