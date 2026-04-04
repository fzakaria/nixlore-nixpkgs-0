From: "ozturkkl" <ozturkkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] framework-control: init at 0.5.2
Date: Sat, 04 Apr 2026 19:50:42 +0000
Message-ID: <499988.rc3035975855@nixpkgs.nixlore.dev>
In-Reply-To: <499988.rc2991641248@nixpkgs.nixlore.dev>
References: <499988@nixpkgs.nixlore.dev> <499988.rc2991641248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499988#discussion_r3035975855
X-GitHub-Login: ozturkkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/framework-control.nix b/nixos/modules/services/hardware/framework-control.nix
> @@ -0,0 +1,40 @@
> [...]
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = lib.getExe cfg.package;
> +        Restart = "on-failure";
> +        RestartSec = "5s";
> +        NoNewPrivileges = true;
> +        PrivateTmp = true;
> +      };

Ok, I just tested the `DynamicUser` one and it definitely broke the EC communication.

```
Apr 04 14:40:21 laptop systemd[1]: Started Framework Control Service.
Apr 04 14:40:22 laptop framework-control[106924]: [ERROR] Failed to communicate with EC. Reason: "Not a Framework Laptop"
Apr 04 14:40:27 laptop framework-control[106924]: [ERROR] Failed to communicate with EC. Reason: "Not a Framework Laptop"
Apr 04 14:40:32 laptop framework-control[106924]: [ERROR] Failed to communicate with EC. Reason: "Not a Framework Laptop"
Apr 04 14:40:38 laptop framework-control[106924]: [ERROR] Failed to communicate with EC. Reason: "Not a Framework Laptop"
Apr 04 14:40:43 laptop framework-control[106924]: [ERROR] Failed to communicate with EC. Reason: "Not a Framework Laptop"
Apr 04 14:40:48 laptop framework-control[106924]: [ERROR] Failed to communicate with EC. Reason: "Not a Framework Laptop"
Apr 04 14:40:54 laptop framework-control[106924]: [ERROR] Failed to communicate with EC. Reason: "Not a Framework Laptop"
Apr 04 14:40:59 laptop framework-control[106924]: [ERROR] Failed to communicate with EC. Reason: "Not a Framework Laptop"
```
