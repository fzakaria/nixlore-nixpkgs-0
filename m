From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: failing during nixos-rebuild-switch-to-configuration
Date: Fri, 30 Jan 2026 08:38:52 +0000
Message-ID: <485137.c3822538261@nixpkgs.nixlore.dev>
In-Reply-To: <485137@nixpkgs.nixlore.dev>
References: <485137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485137#issuecomment-3822538261
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User has reported that this problem was solved after they have disabled `hardware.printers.ensurePrinters` configuration which was failing due to printer not being available

```
Jan 30 01:22:34 nixos systemd[1]: ensure-printers.service: Main process exited, code=exited, status=1/FAILURE
Jan 30 01:22:34 nixos systemd[1]: ensure-printers.service: Failed with result 'exit-code'. 
```

`ensure-printers.service` is very common when machine can't reach printer, but apparently, with old nixos-rebuild this failure was handled differently.
