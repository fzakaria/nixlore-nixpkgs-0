From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/smartd: harden, add nixos tests
Date: Wed, 23 Sep 2026 19:42:55 +0000
Message-ID: <550343.rc4086569809@nixpkgs.nixlore.dev>
In-Reply-To: <550343.patch.b0108a7cbd42@nixpkgs.nixlore.dev>
References: <550343@nixpkgs.nixlore.dev> <550343.patch.b0108a7cbd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550343#discussion_r4086569809
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/smartd.nix b/nixos/tests/smartd.nix
> @@ -0,0 +1,215 @@
> [...]
> +        services.smartd.notifications.test = true;
> +        services.smartd.notifications.wall.enable = false;
> +        services.smartd.notifications.mail = {
> +          enable = true;
> +          sender = "smartd@example.org";
> +          recipient = "admin@example.org";
> +          mailer = pkgs.writeShellScript "fake-sendmail" ''
> +            ${pkgs.coreutils}/bin/cat > /tmp/smartd-mail.out

I think it is risky to perform sandboxing and not testing its effects on sendmail, which is difficult since there are many different sendmail implementations.

I have a similar problem with Fail2ban, which requires the following options to send mail with postfix:

```
NoNewPrivileges = lib.mkForce false;
ReadWritePaths = [ "/var/lib/postfix/queue/maildrop" ];
CapabilityBoundingSet = [ "CAP_DAC_OVERRIDE" ];
```

I wonder if using `systemd-run` to escape the sandbox for sendmail would work, but I am not sure.
