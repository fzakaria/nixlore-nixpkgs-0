From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.mealie: migrate to systemd-nspawn
Date: Sun, 25 Oct 2026 20:17:34 +0000
Message-ID: <578948.rc4372244949@nixpkgs.nixlore.dev>
In-Reply-To: <578948.patch.86b704c8d400@nixpkgs.nixlore.dev>
References: <578948@nixpkgs.nixlore.dev> <578948.patch.86b704c8d400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578948#discussion_r4372244949
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mealie.nix b/nixos/tests/mealie.nix
> @@ -99,12 +99,10 @@
>  
>      postgres.start()
>      test_mealie(postgres)
> -    postgres.send_monitor_command("quit")
> -    postgres.wait_for_shutdown()
> +    postgres.shutdown()

If I read it correctly, this isn't strictly needed?
I'd recommend to remove it entirely, on shutdown each bind-mounted store-path is being umounted individually which I've seen to make a difference in the past. Also, it isn't strictly needed.
