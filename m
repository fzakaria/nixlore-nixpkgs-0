From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: replace `systemd` with `systemdMinimal`
Date: Tue, 09 Sep 2025 09:41:35 +0000
Message-ID: <441287.rc2332781191@nixpkgs.nixlore.dev>
In-Reply-To: <441287.patch.a6c8d7610cfd@nixpkgs.nixlore.dev>
References: <441287@nixpkgs.nixlore.dev> <441287.patch.a6c8d7610cfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441287#discussion_r2332781191
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
> @@ -381,15 +380,15 @@ buildGoModule rec {
>  
>    k3sKillallDeps = [
>      bash
> -    systemd
> +    systemdLibs

The killall script needs `systemctl`:

```
/nix/store/mgwfn4wmgwzr9i1zxl37s4nx0v5gbzjj-k3s-1.33.4+k3s1/bin/.k3s-killall.sh-wrapped: line 13: systemctl: command not found
```
