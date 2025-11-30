From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmox-auto-install-assistant: 9.0.7 -> 9.1.6
Date: Sun, 30 Nov 2025 01:59:40 +0000
Message-ID: <465444.rc2573295596@nixpkgs.nixlore.dev>
In-Reply-To: <465444.rc2573093731@nixpkgs.nixlore.dev>
References: <465444@nixpkgs.nixlore.dev> <465444.rc2573093731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465444#discussion_r2573295596
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix b/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix
> @@ -4,46 +4,50 @@
> [...]
>  
>    postFixup = ''
> -    # these libraries are not actually necessary, only linked in by cargo
> -    # through crate dependencies (unfortunately)
> -    patchelf \
> -      --remove-needed libcrypto.so.3 \
> -      --remove-needed libssl.so.3 \
> -      $out/bin/proxmox-auto-install-assistant

I remember why I removed this. Build was wailing:
```
Inconsistency detected by ld.so: dl-version.c: 204: _dl_check_map_versions: Assertion `needed != NULL' failed!
```

libcrypto.so.3 is not needed, but libssl.so.3 seems to be needed now
