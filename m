From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veroroute: Use qt6 instead of qt5 + VM test
Date: Tue, 12 May 2026 00:00:52 +0000
Message-ID: <512620.rc3222868778@nixpkgs.nixlore.dev>
In-Reply-To: <512620.patch.a6356e7ef374@nixpkgs.nixlore.dev>
References: <512620@nixpkgs.nixlore.dev> <512620.patch.a6356e7ef374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512620#discussion_r3222868778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/veroroute.nix b/nixos/tests/veroroute.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  testScript = ''
> +    start_all()
> +    machine.wait_for_x()
> +
> +    machine.execute("veroroute >&2 &")
> +    machine.wait_until_succeeds("xdotool search --pid $(pidof veroroute)")
> +    machine.screenshot("screen")

Using a VM test for that seems a bit overkill...
