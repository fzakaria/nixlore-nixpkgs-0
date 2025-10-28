From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs-client: add dns_resolver entry to request-key.conf
Date: Tue, 28 Oct 2025 15:21:06 +0000
Message-ID: <455207.c3457038665@nixpkgs.nixlore.dev>
In-Reply-To: <455207@nixpkgs.nixlore.dev>
References: <455207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455207#issuecomment-3457038665
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe the patch never got applied.

After looking at the code, I think that's the case. The code that scans /etc/request-key.d skips symlinks:

```
        while ((d = readdir(dir))) {
                if (d->d_name[0] == '.')
                        continue;
                if (d->d_type != DT_UNKNOWN && d->d_type != DT_REG)
                        continue;
...
```
