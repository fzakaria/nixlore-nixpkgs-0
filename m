From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Tue, 28 Apr 2026 17:38:35 +0000
Message-ID: <494870.rc3156098714@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.d27350a7f7b1@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.d27350a7f7b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3156098714
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kopia.nix b/nixos/tests/kopia.nix
> @@ -0,0 +1,455 @@
> [...]
> +            accessKeyIdFile = s3AccessKeyIdFile;
> +            secretAccessKeyFile = s3SecretAccessKeyFile;
> +            disableTLS = true;
> +          };
> +          inherit passwordFile;
> +          paths = [ "/opt" ];
> +          timerConfig = null;
> +        };

Redundant now after dropping non-file secrets
```suggestion
        # Test: S3 backend (via MinIO)
        s3 = {
          repository.s3 = {
            bucket = "kopia-test";
            endpoint = "server:9000";
            accessKeyIdFile = s3AccessKeyIdFile;
            secretAccessKeyFile = s3SecretAccessKeyFile;
            disableTLS = true;
          };
          inherit passwordFile;
          paths = [ "/opt" ];
          timerConfig = null;
        };
```
