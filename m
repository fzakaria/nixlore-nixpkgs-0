From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: build with fts_flatcurve
Date: Thu, 30 Apr 2026 02:19:50 +0000
Message-ID: <510917.c4349246995@nixpkgs.nixlore.dev>
In-Reply-To: <510917@nixpkgs.nixlore.dev>
References: <510917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510917#issuecomment-4349246995
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you actually using Dovecot on Darwin?
> 
yup. builds for me with
```
❯ jj diff
Modified regular file pkgs/by-name/do/dovecot/generic.nix:
    ...
  81   81:     libstemmer
  82   82:     cyrus_sasl.dev
  83   83:   ]
  84   84:   ++ lib.optionals (stdenv.hostPlatform.isLinux && lib.versionAtLeast version "2.4") [
  85   85:     # fts_flatcurve built-in
  86   86:     xapian
  87   87:   ]
  ```
edit

> Fails without xapian, too:
>
I didn't see that one on my machine using `nixpkgs-unstable` at rev 6368eda6
