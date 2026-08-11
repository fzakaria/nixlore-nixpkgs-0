From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/eternal-terminal: fix systemd service mis-tracks etserver --daemon; add opt-in telemetry setting; add tomasrivera as maintainer
Date: Tue, 11 Aug 2026 12:25:55 +0000
Message-ID: <551376.c5253124886@nixpkgs.nixlore.dev>
In-Reply-To: <551376@nixpkgs.nixlore.dev>
References: <551376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551376#issuecomment-5253124886
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the config only gets used with the systemd service or it's written to a config file to be used every time we call the package?

For this module, the config gets rendered directly into the `ExecStart` string. If you have a live setup where you're using this, you can find the path to the config file by running `systemctl cat eternal-terminal.service`.

(Alternatively if there was a nixos test, you could've built `nixosTests.<name>.nodes.<machine-name>.system.build.etc` and inspected the file statically in `result/etc/systemd/system/eternal-terminal.service`, but there doesn't seem to be any nixos tests for this module unfortunately)
