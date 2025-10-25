From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svp: 4.6.263 -> 4.7.305
Date: Sat, 25 Oct 2025 06:08:45 +0000
Message-ID: <455327.rc2462599881@nixpkgs.nixlore.dev>
In-Reply-To: <455327.patch.62f5b273a0b7@nixpkgs.nixlore.dev>
References: <455327@nixpkgs.nixlore.dev> <455327.patch.62f5b273a0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455327#discussion_r2462599881
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svp/package.nix b/pkgs/by-name/sv/svp/package.nix
> @@ -40,48 +34,39 @@ let
>    '';
>  
>    libraries = [

Please add the following utility to SVPManager's PATH:
```nix

# SVP expects findmnt to return path to storage device for software protection.
# Workaround for tmp-as-root and encrypted root use cases, by returning first storage device on system.
fakeFindmnt = writeShellScriptBin "findmnt" ''
  find /dev/ -name 'nvme*n*p*' -or -name 'sd*' -or -name 'vd*' 2>/dev/null | sort | head -n1
'';
```
