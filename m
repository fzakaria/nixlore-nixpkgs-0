From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Tue, 07 Apr 2026 22:31:39 +0000
Message-ID: <501051.rc3048215730@nixpkgs.nixlore.dev>
In-Reply-To: <501051.rc3037094126@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.rc3037094126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3048215730
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/yamtrack.nix b/nixos/tests/web-apps/yamtrack.nix
> @@ -0,0 +1,33 @@
> [...]
> +    machine.wait_for_unit('yamtrack.service')
> +
> +    @polling_condition
> +    def yamtrack_running():
> +      machine.fail("systemctl is-failed yamtrack")
> +
> +    with yamtrack_running: # type: ignore[union-attr]
> +      machine.wait_for_open_port(8002) # yamtrack

Because nginx forwards requests to port 8002 and likely starts before yamtrack, only waiting for port 80 would result in a 502 Bad Gateway.
