From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need `restic` module `extraForget` options
Date: Fri, 05 Dec 2025 18:39:35 +0000
Message-ID: <468191.c3618080416@nixpkgs.nixlore.dev>
In-Reply-To: <468191@nixpkgs.nixlore.dev>
References: <468191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468191#issuecomment-3618080416
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked further into it. The reason that `extraOptions` doesn't work is probably because it prepends `-o ` to each option listed. So I will try to work around this by simply hacking it like this

```nix
            extraOptions = [
              "sftp.command='ssh restic@${backupHost} -i ${config.age.secrets.resticSsh.path} -s sftp' --retry-lock 48h"
              # Reduce failures due to concurrent operations on single repository
              # Fix: When this option is added as below, `-o` is prepended, which makes it not work. So we smuggle it in
              # together with the sftp command from above
              # "--retry-lock=48h"
            ];
```
