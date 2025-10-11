From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ghidra-server: init
Date: Sat, 11 Oct 2025 04:03:24 +0000
Message-ID: <438984.rc2422456464@nixpkgs.nixlore.dev>
In-Reply-To: <438984.patch.af252305760a@nixpkgs.nixlore.dev>
References: <438984@nixpkgs.nixlore.dev> <438984.patch.af252305760a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438984#discussion_r2422456464
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/ghidra-server.nix b/nixos/modules/services/databases/ghidra-server.nix
> @@ -0,0 +1,241 @@
> [...]
> +    systemd.tmpfiles.rules = [
> +      "L+ /etc/ghidra-server.conf - - - - ${ghidraServerConfigFile}"
> +    ];
> +
> +    systemd.services.ghidra-server = {
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ cfg.javaPackage ];

Installing the file via `tmpfiles` will not cause the ghidra server to automatically restart whenever the config is updated. Activation script + `restartTriggers` might be a better way to go about it.

```suggestion
    environment.etc."ghidra-server.conf".source = ghidraServerConfigFile;

    systemd.services.ghidra-server = {
      after = [ "network.target" ];
      wantedBy = [ "multi-user.target" ];
      path = [ cfg.javaPackage ];
      restartTriggers = [ ghidraServerConfigFile ];
```
