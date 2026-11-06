From: "kpine" <kpine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zwave-js-ui: fix OTA updates
Date: Fri, 06 Nov 2026 07:01:41 +0000
Message-ID: <565292.rc4489873899@nixpkgs.nixlore.dev>
In-Reply-To: <565292.patch.f7611e4a9509@nixpkgs.nixlore.dev>
References: <565292@nixpkgs.nixlore.dev> <565292.patch.f7611e4a9509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565292#discussion_r4489873899
X-GitHub-Login: kpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js-ui.nix b/nixos/modules/services/home-automation/zwave-js-ui.nix
> @@ -82,6 +88,10 @@ in
>          RootDirectory = "%t/zwave-js-ui";
>          BindReadOnlyPaths = [
>            "/nix/store"
> +          "/etc/hosts"
> +          "/etc/nsswitch.conf"
> +          "/etc/resolv.conf"
> +          "/run/systemd/resolve"

```suggestion
          "-/etc/hosts"
          "-/etc/nsswitch.conf"
          "-/etc/resolv.conf"
        ]
        ++ lib.optionals config.services.resolved.enable [
          "/run/systemd/resolve/stub-resolv.conf"
          "/run/systemd/resolve/resolv.conf"
        ];
```

I don't use resolved so the `/run/systemd/resolve` bind mount fails on my instance:

```text
Nov 05 23:22:46 boba systemd[1]: Started zwave-js-ui.service.
Nov 05 23:22:46 boba (zwave-js-ui)[84286]: zwave-js-ui.service: Failed to set up mount namespacing: /run/systemd/resolve: No such file or directory
Nov 05 23:22:46 boba (zwave-js-ui)[84286]: zwave-js-ui.service: Failed at step NAMESPACE spawning /nix/store/zxil7ras4dqkb3yvfp8x6s4a74v9yj04-zwave-js-ui-11.25.1/bin/zwave-js-ui: No such file or directory
Nov 05 23:22:46 boba systemd[1]: zwave-js-ui.service: Main process exited, code=exited, status=226/NAMESPACE
Nov 05 23:22:46 boba systemd[1]: zwave-js-ui.service: Failed with result 'exit-code'.
```

The suggested change is based on examples from other service modules and at least works for me, although I can't vouch for the resolved config.

(Also, unrelated but `builtins.storeDir` would be preferable over a hard-coded `/nix/store`?)
