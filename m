From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] open-vm-tools: fix dlopen path to libguestStoreClient.so.0, fix vm-support script
Date: Thu, 31 Jul 2025 17:31:46 +0000
Message-ID: <429110.rc2245993378@nixpkgs.nixlore.dev>
In-Reply-To: <429110.patch.f8218b54bda7@nixpkgs.nixlore.dev>
References: <429110@nixpkgs.nixlore.dev> <429110.patch.f8218b54bda7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429110#discussion_r2245993378
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
> @@ -149,6 +164,16 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    postInstall = ''
> +    wrapProgram "$out/bin/vm-support" \
> +      --prefix PATH ':' "${
> +        makeBinPath [
> +          iproute2
> +          pciutils # for lspci

This doesn't seem to inject `lspci` into the script. Running `vm-support` gives me:

```
[nix-shell:~/.cache/nixpkgs-review/pr-429110]$ sudo ./results/open-vm-tools-x86_64-linux/bin/vm-support 

VMware UNIX Support Script 0.98


Collecting support information...

3

Either could not run lspci
-M
-vvv
-xxxx or could not write to
/tmp/vm-support.IvsTjt/tmp/lspci1.txt
Do you have a full disk? Continuing...

3

Either could not run lspci
-t
-v
-F
/tmp/vm-support.IvsTjt/tmp/lspci1.txt or could not write to
/tmp/vm-support.IvsTjt/tmp/lspci2.txt
Do you have a full disk? Continuing...

3

Either could not run lspci
-vvv
or could not write to/tmp/vm-support.IvsTjt/tmp/lspci3.txt
Do you have a full disk? Continuing...

which: no rpm in (/run/wrappers/bin:/root/.nix-profile/bin:/nix/profile/bin:/root/.local/state/nix/profile/bin:/etc/profiles/per-user/root/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
which: no apt in (/run/wrappers/bin:/root/.nix-profile/bin:/nix/profile/bin:/root/.local/state/nix/profile/bin:/etc/profiles/per-user/root/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)

Creating tar archive...

tar: Removing leading `/' from member names

Skipping support data transfer to the host.


Done, support data available in 'vm-2025-07-31.62627.tar.gz'.
```
