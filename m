From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-cpp-turboquant-amesianx: init at 1.6.0
Date: Sat, 18 Apr 2026 20:46:41 +0000
Message-ID: <510288.rc3105811935@nixpkgs.nixlore.dev>
In-Reply-To: <510288.patch.7146d46be221@nixpkgs.nixlore.dev>
References: <510288@nixpkgs.nixlore.dev> <510288.patch.7146d46be221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510288#discussion_r3105811935
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix b/pkgs/by-name/ll/llama-cpp-turboquant-amesianx/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    leaveDotGit = true;
> +    postFetch = ''
> +      git -C "$out" rev-parse --short HEAD > $out/COMMIT
> +      find "$out" -name .git -print0 | xargs -0 rm -rf
> +    '';
> +  };
> +
> +  npmDepsHash = "sha256-f13UBug5CGvMAge+ArkgRzNYCeOeIbIOVLdjgobMhJM=";

when I build it, I get:

```
         specified: sha256-f13UBug5CGvMAge+ArkgRzNYCeOeIbIOVLdjgobMhJM=
            got:    sha256-RAFtsbBGBjteCt5yXhrmHL39rIDJMCFBETgzId2eRRk=
```
