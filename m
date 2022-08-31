From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: authentication and private repositories
Date: Wed, 31 Aug 2022 10:41:01 +0000
Message-ID: <30723.c1232770743@nixpkgs.nixlore.dev>
In-Reply-To: <30723@nixpkgs.nixlore.dev>
References: <30723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30723#issuecomment-1232770743
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our workaround is using pkgs.requireFile:

```nix
  pkgs.requireFile {
        name = "netbox-${cfg.netbox.tag}.tar";
        sha256 = cfg.netbox.hash;
        message = let
            base = "...";
            url = "...";
            file = "...";
          in ''
          Unfortunately we cannot download ${file} automatically.

          Please execute the following commands to download it yourself and add it to the Nix store manually:

            docker login ${base} &&\\
            docker pull ${url} &&\\
            docker save ${url} -o ${file} &&\\
            nix-prefetch-url --type sha256 "file://\$PWD/${file}" &&\\
            docker image rm ${url} &&\\
            rm ${file}
        '';
      }
```

Only big downside is that `docker save` is not stable across platforms (Darwin users will produce different binary output for mysterious reasons, in a situation where you have some Linux and some Darwin users this will cause quite a bit of friction).
