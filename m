From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/eternal-terminal: fix systemd service mis-tracks etserver --daemon; add opt-in telemetry setting; add tomasrivera as maintainer
Date: Tue, 11 Aug 2026 13:00:04 +0000
Message-ID: <551376.rc3758151017@nixpkgs.nixlore.dev>
In-Reply-To: <551376.rc3757866593@nixpkgs.nixlore.dev>
References: <551376@nixpkgs.nixlore.dev> <551376.rc3757866593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551376#discussion_r3758151017
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/eternal-terminal.nix b/nixos/modules/services/networking/eternal-terminal.nix
> @@ -83,6 +91,7 @@ in
>              verbose = ${toString cfg.verbosity}
>              silent = ${if cfg.silent then "1" else "0"}
>              logsize = ${toString cfg.logSize}
> +            telemetry = ${toString cfg.telemetry}

You can probably use [`lib.boolToString`](https://noogle.dev/f/lib/boolToString/)
