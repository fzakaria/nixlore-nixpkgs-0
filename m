From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/apparmor: causes `audit-rules-nixos.service` to fail
Date: Fri, 26 Jun 2026 09:08:54 +0000
Message-ID: <483085.c4808144865@nixpkgs.nixlore.dev>
In-Reply-To: <483085@nixpkgs.nixlore.dev>
References: <483085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483085#issuecomment-4808144865
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whilst we wait for the backport PR to be released, a valid fix is:

```
security.lsm = lib.mkBefore [ "apparmor" ];
```

Which results in a lsm module list looking like: `apparmor,yama,...,apparmor`. However the kernel dedpulicates the modules, so it is absolutely fine until the fix is ported.

Probably good until this is merged: https://github.com/NixOS/nixpkgs/pull/535329
