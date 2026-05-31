From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.05_=E2=80=93_Release_schedule?=
Date: Sun, 31 May 2026 21:45:35 +0000
Message-ID: <503391.c4588191227@nixpkgs.nixlore.dev>
In-Reply-To: <503391@nixpkgs.nixlore.dev>
References: <503391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503391#issuecomment-4588191227
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it too late to mention somewhere in the release notes that https://github.com/NixOS/nixpkgs/pull/452972 breaks configs with:

```nix
services.nginx.sslDhparam = config.security.dhparams.params.nginx.path;
security.dhparams.params.nginx = { };
```

?

I think the correct migration is:

```nix
services.nginx.sslDhparam = true;
# delete: security.dhparams.params.nginx = { };
```

but then it follows up saying that the whole `security.dhparam` is now deprecated, which is not mentioned in the release notes either. According to the notice, it will be removed in 26.11, so people actually need to migrate entirely away from it now.
