From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdmr: fix darwin build
Date: Sun, 28 Sep 2025 11:01:32 +0000
Message-ID: <446482.c3342928215@nixpkgs.nixlore.dev>
In-Reply-To: <446482@nixpkgs.nixlore.dev>
References: <446482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446482#issuecomment-3342928215
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From your logs:
```
error: derivation '/nix/store/n432az6jxp47cx8p35j4h9rhml8s3wyf-qdmr-0.12.3.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
```

Which is the case for all QT5 applications on Darwin: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/modules/qtbase.nix#L189-L191. Builds fine with a relaxed sandbox.
