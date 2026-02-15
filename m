From: "itpropro" <itpropro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/howdy: incompatible with polkit-127
Date: Sun, 15 Feb 2026 18:48:38 +0000
Message-ID: <483867.c3904989078@nixpkgs.nixlore.dev>
In-Reply-To: <483867@nixpkgs.nixlore.dev>
References: <483867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483867#issuecomment-3904989078
X-GitHub-Login: itpropro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also affects `pam_u2f`. The following snippet fixes that for me:
> 
>     systemd.services."polkit-agent-helper@".serviceConfig = {
>       PrivateDevices = "no";
>       DeviceAllow = [
>         "char-mem"
>         "char-hidraw"
>       ];
>       ProtectHome = "read-only";
>     };

Thanks for this, it broke all applications for me that used pam system auth like 1Password. Hyprland latest with hyprpolkit, rest as above.
