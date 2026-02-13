From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/howdy: incompatible with polkit-127
Date: Fri, 13 Feb 2026 13:19:59 +0000
Message-ID: <483867.c3897207420@nixpkgs.nixlore.dev>
In-Reply-To: <483867@nixpkgs.nixlore.dev>
References: <483867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483867#issuecomment-3897207420
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also affects `pam_u2f`. The following snippet fixes that for me:
```nix
    systemd.services."polkit-agent-helper@".serviceConfig = {
      PrivateDevices = "no";
      DeviceAllow = [
        "char-mem"
        "char-hidraw"
      ];
      ProtectHome = "read-only";
    };
```
