From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmisson: use umask from settings
Date: Fri, 25 Jul 2025 14:07:14 +0000
Message-ID: <428268.c3117952536@nixpkgs.nixlore.dev>
In-Reply-To: <428268@nixpkgs.nixlore.dev>
References: <428268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428268#issuecomment-3117952536
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, in order to properly change directory permissions the following is needed:
I am running transmission in a container, see https://github.com/NixOS/nixpkgs/issues/258793
```
systemd.services.transmission.serviceConfig = {
  ## following 3 lines are needed to make transmission work in a container
  RootDirectoryStartOnly = lib.mkForce false;
  RootDirectory = lib.mkForce "";
  BindReadOnlyPaths = lib.mkForce [ builtins.storeDir "/etc" ];
  ##
  # can be removed after PR goes tru
  UMask = lib.mkForce 007;
  StateDirectoryMode = lib.mkForce 770;
};
system.activationScripts.transmission-daemon = lib.mkForce "";
```
Which I believe should be handled by `cfg.downloadDirPermissions` i believe
