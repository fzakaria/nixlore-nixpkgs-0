From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Sun, 24 May 2026 06:03:05 +0000
Message-ID: <496325.rc3293979241@nixpkgs.nixlore.dev>
In-Reply-To: <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r3293979241
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,338 @@
> [...]
> +      acc: _: instance:
> +      acc
> +      ++ [
> +        {
> +          assertion = instance.registrationTokenFile != null -> instance.url != null;
> +          message = "forgejo.runner.instances.${instance.name}.registrationTokenFile requires `url` to be set.";
> +        }
> +      ]

Suggest adding a per-instance assertion that the rendered `User=` name fits inside systemd's strict-mode username limit.

The unit sets `User = "forgejo-runner-%i"`, so for an instance attribute name `foo` the resulting Unix account is `forgejo-runner-foo`. systemd's strict validator (the path `DynamicUser=` takes) caps usernames at `sysconf(_SC_LOGIN_NAME_MAX)` = `UT_NAMESIZE - 1` = **31** on glibc. If the rendered name is longer, PID 1 rejects it with:
```
forgejo-runner@<name>.service: Failed to spawn 'start' task: Invalid argument
forgejo-runner@<name>.service: Failed with result 'resources'.
```
…and the unit enters an auto-restart loop **before the binary ever runs** — extremely opaque to debug (no journal output from the runner itself, just systemd refusing to spawn). I hit this in production with an instance named `codebergNixTrusted` → `forgejo-runner-codebergNixTrusted` (33 chars).

Catching it at eval time keeps the failure mode out of `systemctl status` mystery territory:
```nix
{
  assertion =
    let n = "forgejo-runner-${escapeSystemdPath instance.name}";
    in builtins.stringLength n <= 31;
  message = "forgejo.runner.instances.${instance.name}: rendered DynamicUser name exceeds systemd's 31-char strict-mode limit (sysconf(_SC_LOGIN_NAME_MAX)). Shorten the instance attribute name to ≤ 16 chars.";
}
```
Happy to push this as a separate PR after this one lands if you'd prefer to keep the initial module minimal.
