From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Mon, 19 Oct 2026 01:43:46 +0000
Message-ID: <543078.rc4309688841@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc4243393236@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc4243393236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4309688841
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/nspawn-interactive.nix b/nixos/tests/nixos-test-driver/nspawn-interactive.nix
> @@ -0,0 +1,104 @@
> [...]
> +        focus_terminal_in_viewer(window)
> +        xdotool("type", "--delay", "50", command)
> +        xdotool("key", "Return")
> +
> +    with subprocess.Popen([
> +        "${lib.getExe' hostPkgs.xorg-server "Xvfb"}", ":99", "-screen", "0", "1280x1024x24", "-ac",
> +    ]) as display:
> +        os.environ["DISPLAY"] = ":99"

We can reuse the existing display if interactive. I'll do it.
