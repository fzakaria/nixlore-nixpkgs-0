From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sun, 11 Oct 2026 21:56:58 +0000
Message-ID: <543078.rc4243393236@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.2d3192e5e50c@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.2d3192e5e50c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4243393236
X-GitHub-Login: Ma27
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

How to debug this in interactive mode?
I do wonder if just leaving out DISPLAY might be sufficient already 🤔
