From: "monr3d" <monr3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/misc/soft-serve: service does not have permissions to execute hooks
Date: Wed, 13 May 2026 17:15:41 +0000
Message-ID: <498748.c4443542295@nixpkgs.nixlore.dev>
In-Reply-To: <498748@nixpkgs.nixlore.dev>
References: <498748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498748#issuecomment-4443542295
X-GitHub-Login: monr3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is a bit frustrating that this behavior is not documented in the manual for `DynamicUser`. Overriding this with `ExecPaths` seems to fix it. You can add it in your config to fix it now.
> 
> ```
> systemd.services.soft-serve.serviceConfig.ExecPaths = "/var/lib/soft-serve";
> ```

Hi! Thanks for working on this. While the addition of `ExecPaths` successfully fixes the hook execution issue, it unfortunately introduces a new bug on fresh installations.
```text
May 13 16:30:36 xxx (soft)[5481]: soft-serve.service: Failed to set up mount namespacing: /var/lib/private/soft-serve/repos: No such file or directory
May 13 16:30:36 xxx (soft)[5481]: soft-serve.service: Failed at step NAMESPACE spawning /nix/store/2yvn2h0hi6mfx1bir7cv58y4hw9i3psk-soft-serve-0.11.6/bin/soft: No such file or directory
```
The issue happens on the very first start of the service. `systemd` tries to apply the `ExecPaths` permissions to the `repos` directory before the `soft-serve` binary has had a chance to run and actually create that directory. `systemd` panics because the folder doesn't exist yet, resulting in a `226/NAMESPACE` crash.

We can fix this natively within the module by updating `StateDirectory`. Systemd accepts a space-separated list of directories here, which will force it to pre-create the nested `repos` folder with the correct ownership before it evaluates `ExecPaths`.

```nix
# In the NixOS module:
systemd.services.soft-serve.serviceConfig.StateDirectory = "soft-serve soft-serve/repos";
```
> NOTE: *for anyone hitting this now: you can drop this into your personal config using `lib.mkForce "soft-serve soft-serve/repos"` as a temporary workaround.*
