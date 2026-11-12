From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ensure-wrapper-integrity: why it applies to pkgs.writeShellApplication??
Date: Thu, 12 Nov 2026 08:43:06 +0000
Message-ID: <587047.c6818953089@nixpkgs.nixlore.dev>
In-Reply-To: <587047@nixpkgs.nixlore.dev>
References: <587047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587047#issuecomment-6818953089
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see now:
```nix
    mail.sendmailSetuidWrapper = {
      enable = true;
      program = "notify-system";
      source = lib.getExe notify;
      owner = "root";
      group = "root";
      setuid = true;
      setgid = true;
    };
```

But god dammit, why.
