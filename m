From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot_2_3: fix building of `withMySQL = true`
Date: Sun, 07 Jun 2026 21:23:25 +0000
Message-ID: <529130.c4644141170@nixpkgs.nixlore.dev>
In-Reply-To: <529130@nixpkgs.nixlore.dev>
References: <529130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529130#issuecomment-4644141170
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fixed simply by adding `libmysqlclient` to `nativeBuildInputs`?

Works for `pkgs.dovecot_2_3`.
With `pkgs.dovecot_2_4`:
```
checking for mysqlclient... no
checking for libmariadb... no
checking for libmysqlclient library in expected file paths... none found
configure: error: cannot build with MySQL support: Neither MySQL (mysqlclient) nor MariaDB library (libmariadb) found
```
I've switched to `nativeBuildInputs` on 2.3 only: https://github.com/NixOS/nixpkgs/compare/c440d2593fdfec7ba01d80a4c9c452d4239acc35..c5f0886d54919e0157bb83fa096d60e6f874a645
