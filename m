From: "hectorgray" <hectorgray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: separate `writeNu`'s shebang from script contents
Date: Sun, 04 Oct 2026 03:41:54 +0000
Message-ID: <542991.c5976244024@nixpkgs.nixlore.dev>
In-Reply-To: <542991@nixpkgs.nixlore.dev>
References: <542991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542991#issuecomment-5976244024
X-GitHub-Login: hectorgray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken file-path arguments to `writeNuBin`, e.g. `pkgs.writers.writeNuBin "uoa" ./uoa.nu`.

```
asus :: ~ » uoa
Error: nu::shell::external_command

  × External command failed
   ╭─[/nix/store/313vhq4v0fg2gfn9rwkjizf334ql0144-uoa/bin/uoa:3:1]
 2 │ 
 3 │ /nix/store/3w6y5w5rilpn26sgj6g6qbhld3d0f9rg-uoa.nu
   · ─────────────────────────┬────────────────────────
   ·                          ╰── Command `/nix/store/3w6y5w5rilpn26sgj6g6qbhld3d0f9rg-uoa.nu` not found
   ╰────
  help: `/nix/store/3w6y5w5rilpn26sgj6g6qbhld3d0f9rg-uoa.nu` refers to a file that is not
        executable. Did you forget to set execute permissions?
```

The `"\n${argsOrScript}"` interpolation coerces the path into a string, so `makeScriptWriter` takes its string branch instead of its file-path branch. It then writes the newline and store path as script contents, rather than reading the source file.

I'm using `builtins.readFile ./uoa.nu` as a workaround but this is a regression.
