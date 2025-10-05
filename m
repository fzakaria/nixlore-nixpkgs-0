From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ghidra-server: init
Date: Sun, 05 Oct 2025 05:53:14 +0000
Message-ID: <438984.rc2404299814@nixpkgs.nixlore.dev>
In-Reply-To: <438984.patch.af252305760a@nixpkgs.nixlore.dev>
References: <438984@nixpkgs.nixlore.dev> <438984.patch.af252305760a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438984#discussion_r2404299814
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/ghidra-server.nix b/nixos/modules/services/databases/ghidra-server.nix
> @@ -0,0 +1,264 @@
> [...]
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ cfg.javaPackage ];
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        TimeoutSec = "300";

With the service marked as `Type=simple`, I believe it will be considered started from the moment `ExecStart` has been run.

```suggestion
        TimeoutStopSec = "300";
```
