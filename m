From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Thu, 11 Dec 2025 13:15:26 +0000
Message-ID: <469788.rc2610547542@nixpkgs.nixlore.dev>
In-Reply-To: <469788.patch.49bd3e5ef62c@nixpkgs.nixlore.dev>
References: <469788@nixpkgs.nixlore.dev> <469788.patch.49bd3e5ef62c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469788#discussion_r2610547542
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/default.nix b/nixos/tests/rancher/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +          diskSize = 8092;
> +        };
> +      }
> +      .${rancherDistro};
> +  };
> +
> +  importTest =
> +    path: extraArgs: lib.mapAttrs (_: pkg: import path ((mkTestArgs pkg) // extraArgs)) allPackages;

Why even pass `extraArgs`, if it's not used anywhere? What would it be used for?
