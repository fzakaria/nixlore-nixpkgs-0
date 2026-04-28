From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: patch to allow in-store plugin binaries
Date: Tue, 28 Apr 2026 14:44:12 +0000
Message-ID: <513848.r4189839093@nixpkgs.nixlore.dev>
In-Reply-To: <513848@nixpkgs.nixlore.dev>
References: <513848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513848#pullrequestreview-4189839093
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm sorry, but this approach is inherently flawed.

You still need the sha256 checksum of your plugin in your `/nix/store` and keep that updated e.g. after a channel bump, assuming a source build.

And even if you resort to `builtins.hashFile` at eval time, I would expect you to still run into version conflicts of the plugin catalog or OpenBao being upset because you ripped all the previous version from under its feet, assuming `pkgs.buildEnv` from #513847.

What you could do instead is copying your plugin into the `plugin_dir`. This has the upside of not breaking other aspects of OpenBao at runtime and allows you to mix pre-downloaded declarative plugins _alongside_ OCI plugins.

There are various ways to accomplish this. Consider looking into `systemd.tmpfiles.settings` or simply `systemd.services.openbao.preStart`, depending on how you want a `switch-to-configuration` to apply your change, since `openbao.service` won't restart on change[^1].

[^1]: https://github.com/NixOS/nixpkgs/blob/fb51242fcce98df5e6f30091d3dbd59a9bbd249c/nixos/modules/services/security/openbao.nix#L105
