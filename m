From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mstpd: 0.0.8 -> 0.1.0 (fixes nixosTests.containers-restart_networking)
Date: Sun, 04 Jan 2026 11:02:27 +0000
Message-ID: <476636.c3707977145@nixpkgs.nixlore.dev>
In-Reply-To: <476636@nixpkgs.nixlore.dev>
References: <476636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476636#issuecomment-3707977145
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also looked at this, but there are some issues with the build as it stands. The `bridge-stp` and `mstp_restart` scripts will not work at all since they reset `PATH` to directories that we don't have on NixOS, and they read their config file from an file in the derivation output instead of from the actual `/etc`.

Fixing these will require some changes to the upstream build scripts. Upstream also seems to want to abandon the project, so not sure how likely they are to merge changes.

I'm not sure if we actually use these scripts at all. But maybe we should at least remove them, rather than ship them in a broken state?
