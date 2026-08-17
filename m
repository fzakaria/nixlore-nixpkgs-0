From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: add automatic backup support
Date: Mon, 17 Aug 2026 01:37:36 +0000
Message-ID: <553311.rc3793352983@nixpkgs.nixlore.dev>
In-Reply-To: <553311.patch.254b408e1112@nixpkgs.nixlore.dev>
References: <553311@nixpkgs.nixlore.dev> <553311.patch.254b408e1112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553311#discussion_r3793352983
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kvrocks-backup.nix b/nixos/modules/services/backup/kvrocks-backup.nix
> @@ -0,0 +1,183 @@
> [...]
> +
> +    systemd.services.kvrocks-backup = {
> +      description = "Backup of Kvrocks database";
> +      documentation = [
> +        "https://kvrocks.apache.org/docs/backup"
> +      ];
> +      requires = [ "kvrocks.service" ];
> +      after = [ "kvrocks.service" ];

```suggestion
      after = [
        "kvrocks.service"
        "systemd-tmpfiles-setup.service"
        "systemd-tmpfiles-resetup.service"
      ];
```
