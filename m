From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/harmonia: fix for harmonia 3.1.0
Date: Sat, 02 May 2026 23:03:59 +0000
Message-ID: <515949.c4364908745@nixpkgs.nixlore.dev>
In-Reply-To: <515949@nixpkgs.nixlore.dev>
References: <515949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515949#issuecomment-4364908745
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixosTests.harmonia doesn't use harmonia-daemon.
Setting `services.harmonia.daemon.enable = true` sets `services.harmonia.settings.daemon_socket = daemonCfg.socketPath;`, however daemon_socket was removed in harmonia 3.1.0 and the cache service just errors when setting `daemon_socket`.
