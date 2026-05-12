From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veroroute: Use qt6 instead of qt5 + VM test
Date: Tue, 12 May 2026 04:23:17 +0000
Message-ID: <512620.rc3223676525@nixpkgs.nixlore.dev>
In-Reply-To: <512620.rc3222868778@nixpkgs.nixlore.dev>
References: <512620@nixpkgs.nixlore.dev> <512620.rc3222868778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512620#discussion_r3223676525
X-GitHub-Login: nh2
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

Do we have another way to do it though?

I find it very useful when in reviews of updates you can just check if the GUI starts and renders correctly, and I can just look at that output instead of having to download + run the program manually.

I forgot the `wait_for_text()` though, pushed now.
