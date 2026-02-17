From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: prepare the removal of some patches
Date: Tue, 17 Feb 2026 12:42:27 +0000
Message-ID: <488523.c3914502422@nixpkgs.nixlore.dev>
In-Reply-To: <488523@nixpkgs.nixlore.dev>
References: <488523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488523#issuecomment-3914502422
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started getting a test failure on `dawarich.tests` and I bisected to commit  4aae99b7d791c4db7a7db534cba10714054c5fdc (from this PR).

It appears that `systemd-creds` is no longer in the PATH for the unit. Grepping through nixpkgs shows that there are other modules doing this.
1. Is this expected?
2. If so, what is the recommended migration? Some modules are currently using `${pkgs.systemd}/bin/systemd-creds` and others `${config.systemd.package}/bin/systemd-creds`

https://github.com/NixOS/nixpkgs/blob/7e9f1f09a4f95a552e9bbe182afc331d8cdae713/nixos/modules/services/web-apps/dawarich.nix#L144
