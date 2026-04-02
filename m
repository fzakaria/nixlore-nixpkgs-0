From: "crispyfires" <crispyfires@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-downloader: init at 0.7.5
Date: Thu, 02 Apr 2026 20:12:11 +0000
Message-ID: <505892.rc3030114810@nixpkgs.nixlore.dev>
In-Reply-To: <505892.rc3027280213@nixpkgs.nixlore.dev>
References: <505892@nixpkgs.nixlore.dev> <505892.rc3027280213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505892#discussion_r3030114810
X-GitHub-Login: crispyfires
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-downloader/package.nix b/pkgs/by-name/su/surge-downloader/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "-w"
> +    "-X=github.com/surge-downloader/surge/cmd.Version=${finalAttrs.version}"
> +    "-X=github.com/surge-downloader/surge/cmd.BuildTime=1970-01-01T00:00:00Z"
> +  ];
> +
> +  # Workaround for a test that requires the root path /homeless-shelter to be writeable
> +  postPatch = ''
> +    sed -i 's|logsDir := config.GetLogsDir()|logsDir := config.GetLogsDir(); if v := os.Getenv("TMPDIR"); v != "" { logsDir = filepath.Join(v, "surge-logs") }|' internal/utils/debug_test.go

Replaced with:
```
postPatch = ''
    substituteInPlace internal/utils/debug_test.go \
    --replace-fail 'logsDir := config.GetLogsDir()' 'logsDir := config.GetLogsDir(); if v := os.Getenv("TMPDIR"); v != "" { logsDir = filepath.Join(v, "surge-logs") }'
  '';
```
