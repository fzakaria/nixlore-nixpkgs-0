From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/power-management: add bootCommands and pre-shutdown hooks
Date: Fri, 13 Feb 2026 21:40:50 +0000
Message-ID: <447426.rc2806220725@nixpkgs.nixlore.dev>
In-Reply-To: <447426.patch.59aab770201b@nixpkgs.nixlore.dev>
References: <447426@nixpkgs.nixlore.dev> <447426.patch.59aab770201b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447426#discussion_r2806220725
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -70,31 +85,57 @@ in
> [...]
> -      script = ''
> -        /run/current-system/systemd/bin/systemctl try-restart --no-block post-resume.target
> -        ${cfg.resumeCommands}
> -        ${cfg.powerUpCommands}
> -      '';
> -      serviceConfig.Type = "oneshot";
> +      # Service executed after resuming from suspend/hibernate
> +      post-resume = {

Unrelated to this PR, but this is actually broken according to `systemd.special(7)`. Instead, there should be a single `nixos-sleep-jobs.service`:

```
[Unit]
DefaultDependencies=no
StopWhenUnneeded=yes
Before=sleep.target

[Service]
Type=oneshot
RemainAfterExit=yes
ExecStart=/usr/bin/some-before-command
ExecStop=/Usr/bin/some-after-command

[Install]
WantedBy=sleep.target
```
