From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow disabling the sudoers rule of SSM
Date: Mon, 29 Sep 2025 09:50:04 +0000
Message-ID: <447125.rc2387350104@nixpkgs.nixlore.dev>
In-Reply-To: <447125.patch.ed75ae95a837@nixpkgs.nixlore.dev>
References: <447125@nixpkgs.nixlore.dev> <447125.patch.ed75ae95a837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447125#discussion_r2387350104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/amazon-ssm-agent.nix b/nixos/modules/services/misc/amazon-ssm-agent.nix
> @@ -74,8 +75,10 @@ in
>  
>      # Add user that Session Manager needs, and give it sudo.
>      # This is consistent with Amazon Linux 2 images.
> -    security.sudo.extraRules = [ sudoRule ];
> -    security.sudo-rs.extraRules = [ sudoRule ];
> +    security = lib.mkIf (!cfg.disableSudoersRule) {

```suggestion
    security = lib.mkIf cfg.disableSudoersRule {
```
