From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs: services.zfs.zed.enableMail now requires sendmail wrapper
Date: Wed, 03 Jun 2026 14:46:11 +0000
Message-ID: <527500.c4613609577@nixpkgs.nixlore.dev>
In-Reply-To: <527500@nixpkgs.nixlore.dev>
References: <527500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527500#issuecomment-4613609577
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working like that. Good enough for me. Please re-open if you have issues with this.
```nix
services.mail.sendmailSetuidWrapper = {
  enable = true;
  program = "notify";
  source = lib.getExe notify;
  owner = "root";
  group = "root";
  setuid = true;
  setgid = true;
};
