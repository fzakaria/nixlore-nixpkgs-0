From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 06 Apr 2026 16:51:53 +0000
Message-ID: <494870.rc3040552707@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.1d23deeaa38b@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.1d23deeaa38b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3040552707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/web-service.nix b/nixos/modules/services/backup/kopia/web-service.nix
> @@ -0,0 +1,164 @@
> [...]
> +        let
> +          prefix = "services.kopia.backups.${name}";
> +        in
> +        [
> +          {
> +            assertion =
> +              backup.web.enable -> (backup.web.serverPassword != null || backup.web.serverPasswordFile != null);
> +            message = "${prefix}: one of web.serverPassword or web.serverPasswordFile must be set when web.enable is true";

```suggestion
            message = "${prefix}: web.serverPasswordFile must be set when services.kopia.backups.web.enable is true";
```
