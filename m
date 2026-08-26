From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{fail2ban,prometheus-exporter/fail2ban}: use group for socket permissions + various fixes
Date: Wed, 26 Aug 2026 12:50:30 +0000
Message-ID: <556710.rc3862869069@nixpkgs.nixlore.dev>
In-Reply-To: <556710.patch.6960e2c3acd8@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev> <556710.patch.6960e2c3acd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710#discussion_r3862869069
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -390,6 +390,7 @@ in
>        ++ cfg.extraPackages;
>  
>        serviceConfig = {
> +        Group = "fail2ban";

```suggestion
```

Changing the group of the fail2ban service should not be necessary, since the socket is created by systemd and passed to fail2ban.

While I like the idea of moving the service away from running as root, changing the permissions of the service (even if it is just the group) might break some custom actions, which is why I would like to discuss such changes with other users first.

Relaxing `RuntimeDirectoryMode` to be 0755 for allowing access to the socket should be fine, since the runtime directory contains nothing sensitive which is not protected by its own permissions.
To ensure that it is not accidentally changed back add the following lines to the fail2ban test script:
```python
# Verify that the socket is reachable via the fail2ban group
machine.succeed("sudo -u nobody -g fail2ban fail2ban-client ping")
```
