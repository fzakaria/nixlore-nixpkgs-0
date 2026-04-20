From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 20 Apr 2026 23:28:33 +0000
Message-ID: <494870.rc3114199736@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.1d23deeaa38b@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.1d23deeaa38b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3114199736
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/web-service.nix b/nixos/modules/services/backup/kopia/web-service.nix
> @@ -0,0 +1,148 @@
> [...]
> +        }
> +        {
> +          assertion = backup.web.serverPassword == null || backup.web.serverPasswordFile == null;
> +          message = "services.kopia.backups.${name}: web.serverPassword and web.serverPasswordFile are mutually exclusive";
> +        }
> +        {
> +          assertion = (backup.web.tlsCertFile != null) == (backup.web.tlsKeyFile != null);
> +          message = "services.kopia.backups.${name}: both web.tlsCertFile and web.tlsKeyFile must be set";

```suggestion
          message = "services.kopia.backups.${name}: web.tlsCertFile and web.tlsKeyFile must be set together: specify both to enable TLS, or neither to disable it";
```

The current message sounds as if these options are fully mandatory
