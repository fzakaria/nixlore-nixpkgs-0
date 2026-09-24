From: "kalishxern" <kalishxern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unixODBCDrivers.sqlite: install phase fails, $out/lib not created
Date: Thu, 24 Sep 2026 16:26:14 +0000
Message-ID: <566377.c5818015686@nixpkgs.nixlore.dev>
In-Reply-To: <566377@nixpkgs.nixlore.dev>
References: <566377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566377#issuecomment-5818015686
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix in the channel (nixpkgs-26.11pre, sqlite drv 9g4y8p2f) fails at a later step:

mv: missing destination file operand after '.../lib'

The post-install mv runs with one argument. The mkdir fix landed but the file move is broken.
