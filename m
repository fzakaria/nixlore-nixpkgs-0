From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/eternal-terminal: fix systemd service mis-tracks etserver --daemon; add opt-in telemetry setting; add tomasrivera as maintainer
Date: Tue, 11 Aug 2026 12:20:46 +0000
Message-ID: <551376.rc3757866593@nixpkgs.nixlore.dev>
In-Reply-To: <551376.patch.6eb0587f0747@nixpkgs.nixlore.dev>
References: <551376@nixpkgs.nixlore.dev> <551376.patch.6eb0587f0747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551376#discussion_r3757866593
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

Just double checking here, nix `toString` with bools is a bit quirky. [`toString true` becomes `"1"` while `toString false` becomes `""`](https://wiki.nixos.org/wiki/Nix_Language_Quirks#builtins.toString_handling_of_true_and_false_is_inconsistent). I haven't checked the upstream config format, but maybe the expected values look a bit more like the ones set in `silent` two lines above?
