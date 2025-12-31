From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Wed, 31 Dec 2025 13:16:45 +0000
Message-ID: <475183.rc2655389573@nixpkgs.nixlore.dev>
In-Reply-To: <475183.patch.55ca18efc6ef@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.patch.55ca18efc6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655389573
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py
> @@ -0,0 +1,67 @@
> [...]
> +            raise Exception(
> +                f"Either start or end marker for `{name}` block missing in `{file}`"
> +            )
> +
> +    with open(file, "w") as f:
> +        f.writelines(lines)
> +
> +    run_command(["nixfmt", file])

It's generally bad practice to run an arbitrary nixfmt version against the file.

Ideally, we'd run `treefmt` to get the correctly pinned nixfmt version, any other formatters relevant to the file, and any formatter config nixpkgs is using.

```suggestion
    run_command(["treefmt", "--no-cache", file])
```

---

This does rely on being in a nix-shell though, so you could instead do:

```suggestion
    run_command(["nix-shell", "--run", f"treefmt --no-cache {file}"])
```

If we can assume CWD is the nixpkgs root.
