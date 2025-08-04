From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] open-vm-tools: fix dlopen path to libguestStoreClient.so.0, fix vm-support script
Date: Mon, 04 Aug 2025 18:24:58 +0000
Message-ID: <429110.rc2252279156@nixpkgs.nixlore.dev>
In-Reply-To: <429110.rc2245993378@nixpkgs.nixlore.dev>
References: <429110@nixpkgs.nixlore.dev> <429110.rc2245993378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429110#discussion_r2252279156
X-GitHub-Login: SuperSandro2000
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

```
 ➜ sudo ls tmp/vm-support.M0tleA/tmp -lah
total 968K
drwxr-xr-x 3 root root 4.0K Aug  4 20:23 .
drwx------ 6 root root 4.0K Aug  4 20:23 ..
-rw-r--r-- 1 root root   33 Aug  4 20:23 date.txt
-rw-r--r-- 1 root root  964 Aug  4 20:23 df.txt
-rw-r--r-- 1 root root 105K Aug  4 20:23 dmesg.txt
-rw-r--r-- 1 root root  207 Aug  4 20:23 free.txt
-rw-r--r-- 1 root root 1.3K Aug  4 20:23 ip-addr.txt
-rw-r--r-- 1 root root  768 Aug  4 20:23 ip-route.txt
-rw-r--r-- 1 root root   55 Aug  4 20:23 issue.txt
drwxr-xr-x 2 root root 4.0K Aug  4 20:23 journalctl
-rw-r--r-- 1 root root  330 Aug  4 20:23 locale-current.txt
-rw-r--r-- 1 root root   48 Aug  4 20:23 locale-list.txt
-rw-r--r-- 1 root root 591K Aug  4 20:23 lspci1.txt
-rw-r--r-- 1 root root 1.4K Aug  4 20:23 lspci2.txt
-rw-r--r-- 1 root root 120K Aug  4 20:23 lspci3.txt
-rw-r--r-- 1 root root 5.7K Aug  4 20:23 modules.txt
-rw-r--r-- 1 root root 2.5K Aug  4 20:23 mount.txt
-rw-r--r-- 1 root root  27K Aug  4 20:23 ps-auwwx.txt
-rw-r--r-- 1 root root  37K Aug  4 20:23 ss-lan.txt
-rw-r--r-- 1 root root  818 Aug  4 20:23 ulimit-a.txt
-rw-r--r-- 1 root root    5 Aug  4 20:23 umask.txt
-rw-r--r-- 1 root root   97 Aug  4 20:23 uname.txt
-rw-r--r-- 1 root root   69 Aug  4 20:23 uptime.txt
-rw-r--r-- 1 root root   25 Aug  4 20:23 vm-support-version.txt
```
