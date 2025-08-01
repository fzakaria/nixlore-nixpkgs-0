From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conman: init at 0.3.1
Date: Fri, 01 Aug 2025 15:19:37 +0000
Message-ID: <430136.rc2248245589@nixpkgs.nixlore.dev>
In-Reply-To: <430136.patch.725442d69ca3@nixpkgs.nixlore.dev>
References: <430136@nixpkgs.nixlore.dev> <430136.patch.725442d69ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430136#discussion_r2248245589
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conman/package.nix b/pkgs/by-name/co/conman/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
> +    maintainers = with lib.maintainers; [
> +      frantathefranta
> +    ];
> +  };
> +

```suggestion
  meta = {
    description = "ConMan: The Console Manager";
    homepage = "https://github.com/dun/conman";
    license = lib.licenses.gpl3Plus;
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
    maintainers = with lib.maintainers; [
      frantathefranta
    ];
  };
```
1. `with lib` was used and abused to death in the past, now it's frowned upon
2. why exactly amd64 and arm64 Linux? you can just set `lib.platforms.linux`
