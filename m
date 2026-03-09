From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/power-management: only create systemd units when used
Date: Mon, 09 Mar 2026 20:33:57 +0000
Message-ID: <498320.c4026731245@nixpkgs.nixlore.dev>
In-Reply-To: <498320@nixpkgs.nixlore.dev>
References: <498320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498320#issuecomment-4026731245
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about adding an assertion in `nixos/modules/system/boot/systemd.nix` around lines 558-576.
Something like : 
```
            (optional (
              !(service.serviceConfig ? ExecStart)
              && (service.serviceConfig.Type or "") != "oneshot"
            ) "Service '${name}.service' has no ExecStart directive.")
```
(not checking for oneshot as it can be valid with `RemainAfterExits=yes` and `ExecStop=`)
