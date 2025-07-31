From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] nixos/garage: set LimitNOFILE
Date: Thu, 31 Jul 2025 09:09:05 +0000
Message-ID: <429643.c3139148666@nixpkgs.nixlore.dev>
In-Reply-To: <429643@nixpkgs.nixlore.dev>
References: <429643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429643#issuecomment-3139148666
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did test this change on our `garage` cluster with the following snippet and `garage.service` starts fine:
```
systemd.services.garage.serviceConfig = {
    LimitNOFILE = 42000;
};
```

```
❯ sudo systemctl cat garage | grep Limit
LimitNOFILE=42000
```
