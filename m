From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers of NixOS tests cannot ssh into another container
Date: Sat, 10 Oct 2026 17:58:15 +0000
Message-ID: <571668.c6100516279@nixpkgs.nixlore.dev>
In-Reply-To: <571668@nixpkgs.nixlore.dev>
References: <571668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571668#issuecomment-6100516279
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2) seems interesting. What happens if you try to use `--bind-ro=/nix/store:/nix/store:rootidmap`?

Here is the Nixpkgs patch I used:

```diff
--- a/nixos/modules/virtualisation/nspawn-container/default.nix
+++ b/nixos/modules/virtualisation/nspawn-container/default.nix
@@ -86,7 +86,7 @@ in
     virtualisation.systemd-nspawn.options = [
       "--private-network"
       "--machine=${config.system.name}"
-      "--bind-ro=/nix/store:/nix/store"
+      "--bind-ro=/nix/store:/nix/store:rootidmap"
 
       # systemd-nspawn does some cleverness to mount a procfs and sysfs in an
       # unprivileged container, see
```

IIRC, there was no useful log.  The log just said systemd-nspawn exited with non-zero.  Probably more modifications are needed to get useful logs.
