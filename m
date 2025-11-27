From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager-ssh: init at 1.4.2
Date: Thu, 27 Nov 2025 19:57:31 +0000
Message-ID: <465634.rc2569876942@nixpkgs.nixlore.dev>
In-Reply-To: <465634.patch.fd4160770720@nixpkgs.nixlore.dev>
References: <465634@nixpkgs.nixlore.dev> <465634.patch.fd4160770720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465634#discussion_r2569876942
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkmanager-ssh/package.nix b/pkgs/by-name/ne/networkmanager-ssh/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    repo = "NetworkManager-ssh";
> +    rev = "tags/${version}";
> +    sha256 = "sha256-ExCU22V4fYuFXW/HqJ39+PbYykXu4rpk8+3/hg9KTMo=";
> +  };
> +
> +  patches = [
> +    ./fix-paths.patch
> +  ];

```suggestion
  postPatch = ''
    substituteInPlace src/nm-ssh-service.c \
      --replace-fail /usr/bin/ssh ${lib.getExe openssh} \
      --replace-fail /usr/bin/sshpass ${lib.getExe sshpass}
  '';
```
Nix can be used outside of NixOS, thus you should never use NixOS paths outside of `nixos/modules`
