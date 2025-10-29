From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: replace `mkdir` in systemd units with `*Directory` equivalents
Date: Wed, 29 Oct 2025 12:36:21 +0000
Message-ID: <450232.rc2472850485@nixpkgs.nixlore.dev>
In-Reply-To: <450232@nixpkgs.nixlore.dev>
References: <450232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450232#discussion_r2472850485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -173,29 +172,30 @@ in
> [...]
> +        StateDirectory = [
> +          "glusterd"
> +          "glusterd/glusterd/hooks"
> +
> +          # `glusterfind` needs dirs that upstream installs at `make install` phase
> +          # https://github.com/gluster/glusterfs/blob/v3.10.2/tools/glusterfind/Makefile.am#L16-L17
> +          "glusterd/glusterfind/.keys"
> +          "glusterd/glusterd/hooks/1/delete/post"

```suggestion
          "glusterd/hooks/1/delete/post"
```
Shouldn't this be like this?
