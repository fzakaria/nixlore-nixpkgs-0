From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/power-management: only create systemd units when used
Date: Tue, 10 Mar 2026 16:39:01 +0000
Message-ID: <498320.rc2913041127@nixpkgs.nixlore.dev>
In-Reply-To: <498320.rc2907724615@nixpkgs.nixlore.dev>
References: <498320@nixpkgs.nixlore.dev> <498320.rc2907724615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498320#discussion_r2913041127
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -101,6 +102,7 @@ in
>      systemd.services = {
>        # Service executed before suspending/hibernating.
>        pre-sleep = {
> +        enable = cfg.powerDownCommands != "";

I'm reluctant to introduce a dependency between the list of systemd services and the power management commands. When I tried that, I got a recursive eval error due to:

https://github.com/NixOS/nixpkgs/blob/8f7ad1dd9634fc7fcad7e4e8dca6c0ccabc7af42/nixos/modules/services/networking/dhcpcd.nix#L409-L412

Yes, that error was due to the `post-resume` hook, but some user could just as easily write:

```nix
powerManagement.powerUpCommands = lib.mkIf config.systemd.services....
```

I believe (although I'm a complete noob here) that making `config.systemd.services` a lazy attribute set may help here, but that's well beyond my understanding of NixOS or the scope of this PR.

---

An alternative is to simply guarantee that these scripts are never empty (i.e., what we had before).
