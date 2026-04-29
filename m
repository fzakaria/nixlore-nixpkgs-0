From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openbao: declarative plugin does not work well with NixOS
Date: Wed, 29 Apr 2026 21:40:03 +0000
Message-ID: <513847.c4347704195@nixpkgs.nixlore.dev>
In-Reply-To: <513847@nixpkgs.nixlore.dev>
References: <513847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513847#issuecomment-4347704195
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently on mobile, but this looks a lot like `mount -o noexec` because of systemd id-mapped directories (inside the namespace of `openbao.service`) implied by `DynamicUser=true`.

In which case we may want to consider a PR for this after-all.

For now, and assuming I am not mistaken, you should be able to work around this issue by setting

```nix
systemd.services.openbao.serviceConfig.ExecPaths = [ "/var/lib/openbao" ];
```

in your config.
