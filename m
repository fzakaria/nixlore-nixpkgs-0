From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 12:56:35 +0000
Message-ID: <428972.rc2236338878@nixpkgs.nixlore.dev>
In-Reply-To: <428972.rc2234487505@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev> <428972.rc2234487505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#discussion_r2236338878
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
> @@ -267,12 +267,22 @@ in
>        in
>        lib.mkIf noDmUsed (lib.mkDefault false);
>  
> +    # We can't just rely on 'Conflicts=autovt@tty1.service' because
> +    # 'switch-to-configuration switch' will start 'autovt@tty1.service'
> +    # and kill us.

The `greetd` module [doesn’t get `systemd.services.display-manager.enable` set](https://github.com/ElvishJerricco/nixpkgs/blob/249cbf1ebad21652fe49c77580535fb9709b13d6/nixos/modules/services/display-managers/default.nix#L254-L268), which is actually the correct thing, because it uses the upstream `greetd` service. So this doesn’t apply and the `greetd` module needs to do it separately. (Yeah, it’s confusing.)

Using the upstream service files is the direction we should be moving in since our abstraction layer here is pretty useless. But it would blow up the scope of this PR too much to do it for all the DMs now. Moving to `tty1` will help make that easier for GDM etc., at least.
