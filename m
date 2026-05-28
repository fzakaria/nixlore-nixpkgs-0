From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Thu, 28 May 2026 05:20:19 +0000
Message-ID: <509954.rc3315494123@nixpkgs.nixlore.dev>
In-Reply-To: <509954.patch.c87d6f2efe42@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev> <509954.patch.c87d6f2efe42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#discussion_r3315494123
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/unpackerr.nix b/nixos/tests/unpackerr.nix
> @@ -0,0 +1,39 @@
> [...]
> +        };
> +      };
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit("unpackerr.service")
> +    machine.wait_until_succeeds("journalctl -u unpackerr.service --grep '\\[Folder\\] Watching \\(fsnotify\\)'", timeout=60)
> +    machine.execute("echo unpackerr-test > /tmp/file.txt && cd /tmp && zip /srv/unpackerr/test.zip ./file.txt && rm ./file.txt")

Better to get clear a error message here if this line fails than to get an opaque error on the next line after a 120s timeout.
```suggestion
    machine.succeed("echo unpackerr-test > /tmp/file.txt && cd /tmp && zip /srv/unpackerr/test.zip ./file.txt && rm ./file.txt")
```
