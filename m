From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Sun, 05 Oct 2025 13:04:15 +0000
Message-ID: <438725.rc2404475926@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r2404475926
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,114 @@
> [...]
> +          after = [ "network.target" ];
> +          wants = [ "network.target" ];
> +          serviceConfig = {
> +            User = "atlantis";
> +            Group = "atlantis";
> +            EnvironmentFile = cfg.environmentFile;
> +            ExecStart = ''
> +              ${cfg.package}/bin/atlantis server ${

We want to avoid refering to `/bin` outside of the package definition
```suggestion
              ${lib.getExe cfg.package} server ${
```
