From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: Delay clean service so it doesnt slow down boot
Date: Thu, 07 Aug 2025 15:06:10 +0000
Message-ID: <431770.rc2260616890@nixpkgs.nixlore.dev>
In-Reply-To: <431770.patch.bfa19339391c@nixpkgs.nixlore.dev>
References: <431770@nixpkgs.nixlore.dev> <431770.patch.bfa19339391c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431770#discussion_r2260616890
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -99,6 +99,7 @@ in
>          script = "exec ${lib.getExe cfg.package} clean all ${cfg.clean.extraArgs}";
>          startAt = cfg.clean.dates;
>          path = [ config.nix.package ];
> +        after = ["default.target"];

```suggestion
        after = [ "default.target" ];
```
shoulda formatted
