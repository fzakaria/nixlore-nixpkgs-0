From: "ThwyIgo" <ThwyIgo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dbus: dbus-broker makes system unbootable
Date: Tue, 05 May 2026 15:40:49 +0000
Message-ID: <516874.c4380801821@nixpkgs.nixlore.dev>
In-Reply-To: <516874@nixpkgs.nixlore.dev>
References: <516874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516874#issuecomment-4380801821
X-GitHub-Login: ThwyIgo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohhh, yeah that's probably the problem. I'm using a impermanence setup where most things are mounted to tmpfs.

`ls -l /etc/machine-id` outputs `lrwxrwxrwx 1 root root 22 mai  5 12:29 /etc/machine-id -> /etc/static/machine-id`, and in my configuration.nix I have:
```nix
environment.etc."machine-id".source = "/nix/persist/etc/machine-id";
```

I'll take a look at https://github.com/nix-community/impermanence and see what they're doing to make things work. Maybe I should start using the impermanence module instead of doing things by hand.

Thanks, I'll try to fix it and if it works, I'll close the issue.
