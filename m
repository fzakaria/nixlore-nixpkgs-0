From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: remove patch in favor of meson flag
Date: Wed, 23 Jul 2025 17:31:48 +0000
Message-ID: <427593.r3048397243@nixpkgs.nixlore.dev>
In-Reply-To: <427593@nixpkgs.nixlore.dev>
References: <427593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427593#pullrequestreview-3048397243
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ok no this is broken and I think we have to have the patch. This build results in `$out/example/tmpfiles.d/20-systemd-ssh-generator.conf` and `$out/lib/systemd/ssh_config.d/20-systemd-ssh-proxy.conf` not existing when they should.

https://github.com/systemd/systemd/blob/04b3529cf1dac9ced0358dddea802f7622dcad95/src/ssh-generator/meson.build#L14-L29

We want the `ENABLE_SSH_PROXY_CONFIG` part, but not the `LINK_SSH_PROXY_DROPIN` part, and `sshconfidir` results in `ENABLE_SSH_PROXY_CONFIG == 0` because of https://github.com/systemd/systemd/blob/04b3529cf1dac9ced0358dddea802f7622dcad95/meson.build#L1756
