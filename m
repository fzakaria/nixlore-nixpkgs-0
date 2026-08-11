From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: init
Date: Tue, 11 Aug 2026 16:09:50 +0000
Message-ID: <511659.rc3759673637@nixpkgs.nixlore.dev>
In-Reply-To: <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
References: <511659@nixpkgs.nixlore.dev> <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511659#discussion_r3759673637
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
> @@ -0,0 +1,247 @@
> [...]
> +
> +      group = lib.mkOption {
> +        type = lib.types.str;
> +        default = "kvrocks";
> +        description = "Group under which kvrocks runs.";
> +      };
> +
> +      listenStream = lib.mkOption {

I did some more testing, and discovered that upstream does not support socket activation with unix sockets. Filed https://github.com/apache/kvrocks/issues/3588.

In the meantime, `port` in the config file has to match whatever port is used by the socket provided over fd3. Maybe we could restructure this to just have the user set either `settings.{bind,port}` or `settings.unixsocket`, and then have a `socketActivation` boolean toggle that enables a systemd socket that sources the information from `settings.{bind,port}`?

You'd probably want two new module `assertions`: `cfg.socketActivation -> (cfg.settings.bind != null && cfg.settings.port = null)` and `cfg.settings.port == null != cfg.settings.unixsocket == null`. Could potentially also consider an assertion that `cfg.settings.bind` only contains one item when socket activated.
