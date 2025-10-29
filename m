From: "marcdonaldoconnor" <marcdonaldoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddns-updater: Fix stuck-in-dns-resolver error
Date: Wed, 29 Oct 2025 09:36:13 +0000
Message-ID: <432758.c3460591635@nixpkgs.nixlore.dev>
In-Reply-To: <432758@nixpkgs.nixlore.dev>
References: <432758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432758#issuecomment-3460591635
X-GitHub-Login: marcdonaldoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, you can also pass an environment variable using the existing NixOS module:

```
services.ddns-updater = {
  enable = true;
  environment = {
    GODEBUG = "netdns=go";
  };
};
```
