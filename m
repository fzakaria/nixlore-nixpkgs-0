From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: replace postBootCommands by a systemd service
Date: Mon, 16 Feb 2026 11:02:01 +0000
Message-ID: <490967.rc2811846715@nixpkgs.nixlore.dev>
In-Reply-To: <490967.patch.809ba09d623b@nixpkgs.nixlore.dev>
References: <490967@nixpkgs.nixlore.dev> <490967.patch.809ba09d623b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490967#discussion_r2811846715
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1236,11 +1236,27 @@ in
> [...]
> +        "nix-daemon.socket"
> +      ];
> +      restartIfChanged = false;
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +      };
> +      script = ''

We could also make this an ExecStartPre of the daemon service but this is fine for me.
