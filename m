From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pomo: init at 1.2.1
Date: Sat, 28 Mar 2026 05:18:28 +0000
Message-ID: <504259.rc3004226401@nixpkgs.nixlore.dev>
In-Reply-To: <504259.r4024894331@nixpkgs.nixlore.dev>
References: <504259@nixpkgs.nixlore.dev> <504259.r4024894331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504259#discussion_r3004226401
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pomo/package.nix b/pkgs/by-name/po/pomo/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    homepage = "https://github.com/Bahaaio/pomo";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [
> +      mugaizzo
> +    ];
> +    mainProgram = "pomo";
> +    # platforms = platforms.unix;
> +  };

```suggestion
  meta = {
    description = "Customizable TUI Pomodoro timer with ASCII art, progress bar, notifications, and stats";
    homepage = "https://github.com/Bahaaio/pomo";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      mugaizzo
    ];
    mainProgram = "pomo";
  };
```
1. `with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary
2. Go builder has predefined platforms value, you don't have to fill it in (unless the program is platform-specific)

[^1]: `with` before small scopes, like lists, is fine
