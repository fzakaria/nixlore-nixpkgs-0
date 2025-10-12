From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: Conform to ShellCheck
Date: Sun, 12 Oct 2025 14:16:30 +0000
Message-ID: <451252.rc2424171430@nixpkgs.nixlore.dev>
In-Reply-To: <451252.patch.9c460bd2cc95@nixpkgs.nixlore.dev>
References: <451252@nixpkgs.nixlore.dev> <451252.patch.9c460bd2cc95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451252#discussion_r2424171430
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -513,6 +514,8 @@ in
>        };
>      };
>  
> +    systemd.enableStrictShellChecks = true;

I don't think a module should decide to enable this system wide. This should be left to the user.

It will surely break a ton of customizations and possibly some in-tree modules too.
