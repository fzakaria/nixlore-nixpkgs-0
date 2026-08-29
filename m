From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages.services.default: init
Date: Sat, 29 Aug 2026 21:25:17 +0000
Message-ID: <554366.rc3887720094@nixpkgs.nixlore.dev>
In-Reply-To: <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
References: <554366@nixpkgs.nixlore.dev> <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554366#discussion_r3887720094
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/service.nix b/pkgs/by-name/gi/git-pages/service.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +      after = [ "network.target" ];
> +      wants = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      restartTriggers = [ config.configData."${configFile}".source ];
> +
> +      serviceConfig = {
> +        ExecStartPre = "${lib.getExe' coreutils "mkdir"} -p data";

```suggestion
        ExecStartPre = "${lib.getExe' coreutils "mkdir"} -p ${cfg.settings.storage.fs.root}/blob";
```
