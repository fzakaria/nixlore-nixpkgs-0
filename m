From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.mealie: migrate to systemd-nspawn
Date: Sun, 25 Oct 2026 20:21:05 +0000
Message-ID: <578948.rc4372254768@nixpkgs.nixlore.dev>
In-Reply-To: <578948.rc4372244949@nixpkgs.nixlore.dev>
References: <578948@nixpkgs.nixlore.dev> <578948.rc4372244949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578948#discussion_r4372254768
X-GitHub-Login: NyCodeGHG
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

you are right, I missed that.
I removed it.
