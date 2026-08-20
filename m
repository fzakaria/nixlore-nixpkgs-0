From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: fix some tests
Date: Thu, 20 Aug 2026 10:19:53 +0000
Message-ID: <554425.rc3820642540@nixpkgs.nixlore.dev>
In-Reply-To: <554425.patch.426d16443407@nixpkgs.nixlore.dev>
References: <554425@nixpkgs.nixlore.dev> <554425.patch.426d16443407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554425#discussion_r3820642540
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-coredump.nix b/nixos/tests/systemd-coredump.nix
> @@ -35,9 +35,11 @@ in
>      {
>        imports = [ commonConfig ];
>        systemd.coredump.enable = false;
> -      systemd.package = pkgs.systemd.override {
> -        withCoredump = false;
> -      };
> +      systemd.package = lib.mkForce (

I don't understand what this does or how it helps you.  Doesn't this still mean this test ends up not running with your overridden package?

(This is also why I am for pushing the `systemd`/`systemdLibs` refactor. So that we can do the `systemd` override using an overlay instead)
