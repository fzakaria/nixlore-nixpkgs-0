From: "Keyruu" <Keyruu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scanservjs: package the backend with the frontend
Date: Sat, 04 Apr 2026 14:42:03 +0000
Message-ID: <492318.c4187213931@nixpkgs.nixlore.dev>
In-Reply-To: <492318@nixpkgs.nixlore.dev>
References: <492318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492318#issuecomment-4187213931
X-GitHub-Login: Keyruu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if I did something wrong but for me this `/var/lib/scanservjs/data/preview/default.jpg` didn't exist, so I had to:
```nix
  systemd.services.scanservjs.serviceConfig.ExecStartPre = [
    "+${pkgs.coreutils}/bin/mkdir -p /var/lib/scanservjs/data/preview"
    "+${pkgs.coreutils}/bin/ln -sf ${pkgs-scanservjs.scanservjs}/lib/data/preview/default.jpg /var/lib/scanservjs/data/preview/default.jpg"
  ];
```

Other than that this works for me!
