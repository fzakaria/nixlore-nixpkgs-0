From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cgit: migrate to by-name, switch to hash
Date: Mon, 06 Apr 2026 19:54:47 +0000
Message-ID: <507324.c4194648830@nixpkgs.nixlore.dev>
In-Reply-To: <507324@nixpkgs.nixlore.dev>
References: <507324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507324#issuecomment-4194648830
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error:

```
error: Cannot build '/nix/store/y0jnb8ynnp3vchqcvhx526w5baip7y1l-cgit-1.2.3.tar.xz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/dr531rimazxahglgs85apc8z2gf1kl6h-cgit-1.2.3.tar.xz
       Last 18 log lines:
       > structuredAttrs is enabled
       >
       > trying https://git.zx2c4.com/cgit/snapshot/cgit-1.2.3.tar.xz
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0           02:15              0
       > curl: (28) Failed to connect to git.zx2c4.com port 443 after 135704 ms: Could not connect to server
       > Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0           00:01              0
       > curl: (35) Recv failure: Connection reset by peer
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (35) Recv failure: Connection reset by peer
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (35) Recv failure: Connection reset by peer
       > error: cannot download cgit-1.2.3.tar.xz from any mirror
       For full logs, run:
         nix log /nix/store/y0jnb8ynnp3vchqcvhx526w5baip7y1l-cgit-1.2.3.tar.xz.drv
```

I guess upgrading to 1.3 (in https://github.com/NixOS/nixpkgs/pull/493637) will fix the issue, so this is a not a conflict per se.
