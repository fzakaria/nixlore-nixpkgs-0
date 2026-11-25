From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretix: starts but only shows Bad Request
Date: Wed, 25 Nov 2026 16:40:00 +0000
Message-ID: <593145.c7168344058@nixpkgs.nixlore.dev>
In-Reply-To: <593145@nixpkgs.nixlore.dev>
References: <593145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593145#issuecomment-7168344058
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try and bisect the recommended proxy settings? Overwrite `extraConfig` in the location block for `/` and add all of these

```
    proxy_set_header        Host $host;
    proxy_set_header        X-Real-IP $remote_addr;
    proxy_set_header        X-Forwarded-For $proxy_add_x_forwarded_for;
    proxy_set_header        X-Forwarded-Proto $scheme;
    proxy_set_header        X-Forwarded-Host $host;
    proxy_set_header        X-Forwarded-Server $hostname;
```

Then, if it makes it work again, remove one by one until you arrive at `Host`, `X-Forwarded-For` and `X-Forwarded-Proto`.
