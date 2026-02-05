From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminneo: fix adminer devenv service when using adminneo pkg
Date: Thu, 05 Feb 2026 10:20:36 +0000
Message-ID: <486883.c3852583323@nixpkgs.nixlore.dev>
In-Reply-To: <486883@nixpkgs.nixlore.dev>
References: <486883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486883#issuecomment-3852583323
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative (reduces one layer of symlinks, but rebuilds package):

```nix
package = pkgs.adminneo.overrideAttrs(previous: { 
   postInstall = (previous.postInstall or "") + ''
      ln -s adminneo.php $out/adminer.php
    ''; 
});
```

This in effect patches the line you want to add directly into the installation script.
