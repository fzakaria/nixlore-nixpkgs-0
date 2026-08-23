From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik: update and revamp module
Date: Sun, 23 Aug 2026 01:48:38 +0000
Message-ID: <553100.c5383653612@nixpkgs.nixlore.dev>
In-Reply-To: <553100@nixpkgs.nixlore.dev>
References: <553100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553100#issuecomment-5383653612
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the module I use on my server from an older version of this PR, which I have been running for the past two years. The migration worked flawlessly, though it didn't hit the `mkRenamedOptionModule`s since the previous version was also using `install.settings` equivalents.

To use the module from this PR, import it with the following changes.
Unless you use `useEnvSubst`, no changes should be required to your configuration.

```diff
meta = {
    maintainers = with lib.maintainers; [
      jackr
      therealgramdalf
    ];
-    doc = ./traefik.md;
+    # Fix eval error on local copy
+    #doc = ./traefik.md;
  };
```
```diff
let
  ...
in
{
+  # Replace the upstream module
+  disabledModules = [ "services/web-servers/traefik.nix" ];
}
```

With this, I have manually tested a few things:
- Replacing `extraFiles` symlinks with the file from the store works, given the correct permissions (see docs)
- `systemd-tmpfiles` will cull files matching the prefix and replace them with the new symlink (see docs)
  - Tested with `systemd-tmpfiles --dry-run --remove --create --prefix /path/to/routing/dir` (I tested without `--dry-run`, added here for safety)
- Traefik will not load `.json` files from `routing.dir`, but it is perfectly fine with `.yml` files with `json` contents
- Traefik will accept a file with a `.json` suffix for the install configuration (since the full path is specified). This likely works the same for `routing.file`, the NixOS tests should cover that case
- My ~22 services proxied through Traefik, configured through `routing.extraFiles`
