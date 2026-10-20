From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: default withLdns to false
Date: Tue, 20 Oct 2026 20:07:55 +0000
Message-ID: <571725.rc4329740015@nixpkgs.nixlore.dev>
In-Reply-To: <571725.rc4329554471@nixpkgs.nixlore.dev>
References: <571725@nixpkgs.nixlore.dev> <571725.rc4329554471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571725#discussion_r4329740015
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -30,7 +30,7 @@
>    libredirect,
>    etcDir ? null,
>    withKerberos ? false,
> -  withLdns ? true,
> +  withLdns ? false,

You'd need to add `anchor /path/to/file/containing/one/DS` to `/etc/resolv.conf`. NixOS doesn't have any sort of config option for that, and can't work with systemd-resolved.
