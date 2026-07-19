From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: add openFirewall option
Date: Sun, 19 Jul 2026 12:31:19 +0000
Message-ID: <543442.rc3610551360@nixpkgs.nixlore.dev>
In-Reply-To: <543442.r4730746782@nixpkgs.nixlore.dev>
References: <543442@nixpkgs.nixlore.dev> <543442.r4730746782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543442#discussion_r3610551360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kdeconnect.nix b/nixos/tests/kdeconnect.nix
> @@ -0,0 +1,33 @@
> [...]
> +    with subtest("openFirewall = true opens the KDE Connect ports"):
> +        withFirewall.wait_for_unit("multi-user.target")
> +        withFirewall.succeed("iptables -L nixos-fw -n | grep -q 'dpts:1714:1764'")
> +
> +    with subtest("openFirewall = false does not open the KDE Connect ports"):
> +        withoutFirewall.wait_for_unit("multi-user.target")
> +        withoutFirewall.fail("iptables -L nixos-fw -n | grep -q 'dpts:1714:1764'")
> +  '';

This tests if the firewall module is working, not if kdeconnect is working. If we cannot easily test kdeconnect, than we can just drop this test.
