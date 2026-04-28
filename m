From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: patch to allow in-store plugin binaries
Date: Tue, 28 Apr 2026 21:43:02 +0000
Message-ID: <513848.c4339303922@nixpkgs.nixlore.dev>
In-Reply-To: <513848@nixpkgs.nixlore.dev>
References: <513848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513848#issuecomment-4339303922
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And even if you resort to builtins.hashFile at eval time, I would expect you to still run into version conflicts of the plugin catalog or OpenBao being upset because you ripped all the previous version from under its feet, assuming pkgs.buildEnv from https://github.com/NixOS/nixpkgs/issues/513847.

I kind of got lost here, what were the expected "version conflicts of the plugin catalog"? Does openbao have a catalog of allowed plugin versions or something? What was the solution?

> There are various ways to accomplish this. Consider looking into systemd.tmpfiles.settings or simply systemd.services.openbao.preStart, depending on how you want a switch-to-configuration to apply your change, since openbao.service won't restart on change[1](https://github.com/NixOS/nixpkgs/pull/513848#user-content-fn-1-2317595121958ed554ef0ccf720956ed).

Setting up plugins at run time kind of sounds yuck on a declarative system like nixos. And I am not really sure I understand how this would fix the above.
