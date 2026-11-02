From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Mon, 02 Nov 2026 18:46:03 +0000
Message-ID: <560397.c6585363372@nixpkgs.nixlore.dev>
In-Reply-To: <560397@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#issuecomment-6585363372
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream (seen [here in Suwayomi-Tsumiru](https://github.com/Suwayomi/Suwayomi-Tsumiru/pull/684), but confirmed in the official discord) is going to be deprecating `basic_auth`.
> 
> Should we set the default to `simple_login`?

I think we should add a warning on the next release since this is a PR for `v2.4.2366`.

> When using authMode = "ui_login", the auth password is never set, making it impossible to log in.

Thanks for testing that! I think we should just use `authMode != "none"` in those areas instead.

> There needs to be an addition of the cfg.settings.server.downloadsPath as a read/write path for systemd.

Something like `ReadWritePaths = [ cfg.dataDir ] ++ lib.optional (cfg.settings.server ? downloadsPath) [ cfg.settings.server.downloadsPath ];` should probably work here. The default is in the data dir so no need to add an option.
