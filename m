From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moonlight-qt: add module
Date: Sat, 04 Jul 2026 13:27:26 +0000
Message-ID: <537882.rc3523264808@nixpkgs.nixlore.dev>
In-Reply-To: <537882.rc3522679644@nixpkgs.nixlore.dev>
References: <537882@nixpkgs.nixlore.dev> <537882.rc3522679644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537882#discussion_r3523264808
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sunshine.nix b/nixos/tests/sunshine.nix
> @@ -40,42 +40,49 @@
> [...]
> +
> +      # set the admin username/password, restart sunshine
> +      sunshine.execute("sunshine --creds sunshine sunshine")
> +      sunshine.systemctl("restart sunshine","root")
> +      sunshine.wait_for_open_port(48010,"localhost")
> +
> +      # initiate pairing from moonlight
> +      moonlight.execute("${moonlightWrapper} pair sunshine --pin 1234 >&2 & disown")

I would like to think that machine.execute() uses normal $PATH, and the wrapper should be first in $PATH. If it's not, the test should fail, right? Isn't that the point of the wrapper, that it's what the user ends up running? The end user should not be running /run/wrappers/bin/moonlight (abspath).
