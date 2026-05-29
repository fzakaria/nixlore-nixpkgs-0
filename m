From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tranquil-pds: init at 0.6.3, tranquil-pds-frontend: init at 0.6.3, nixos/tranquil-pds: init module; nixosTests.tranquil-pds: init
Date: Fri, 29 May 2026 18:03:48 +0000
Message-ID: <525658.rc3326103097@nixpkgs.nixlore.dev>
In-Reply-To: <525658.patch.564795482d23@nixpkgs.nixlore.dev>
References: <525658@nixpkgs.nixlore.dev> <525658.patch.564795482d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525658#discussion_r3326103097
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tranquil-pds.nix b/nixos/modules/services/web-apps/tranquil-pds.nix
> @@ -0,0 +1,262 @@
> [...]
> +
> +          tranquil_store = {
> +            data_dir = mkOption {
> +              type = types.path;
> +              default = "/var/lib/tranquil-pds/store";
> +              description = "Directory for tranquil-store files";
> +            };
> +          };

maybe something like this
```suggestion
          storage = {
            path = mkOption {
              type = types.path;
              default = "${cfg.dataDir}/blobs";
              defaultText = "\${cfg.dataDir}/blobs";
              description = "Directory for storing blobs";
            };
          };

          tranquil_store = {
            data_dir = mkOption {
              type = types.path;
              default = "${cfg.dataDir}/store";
              defaultText = "\${cfg.dataDir}/store";
              description = "Directory for tranquil-store files";
            };
          };
```
