From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/emptty: init module
Date: Tue, 11 Aug 2026 21:49:24 +0000
Message-ID: <537820.rc3761968695@nixpkgs.nixlore.dev>
In-Reply-To: <537820.patch.6ad223a332e1@nixpkgs.nixlore.dev>
References: <537820@nixpkgs.nixlore.dev> <537820.patch.6ad223a332e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537820#discussion_r3761968695
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/emptty.nix b/nixos/modules/services/display-managers/emptty.nix
> @@ -0,0 +1,111 @@
> +{

The package needs some patching to find some tools it is looking for.

```
  postPatch = ''
    substituteInPlace src/session_xorg.go \
      --replace-fail '/usr/bin/mcookie' '${lib.getExe' util-linux "mcookie"}' \
      --replace-fail '/usr/bin/xauth' '${lib.getExe xauth}' \
      --replace-fail '/usr/bin/Xorg' '${lib.getExe' xorg-server "Xorg"}'
  '';
```
