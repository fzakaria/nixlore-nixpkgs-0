From: "CrumblyLiquid" <CrumblyLiquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/firefox-syncserver: Crashes with Access denied for user 'firefox-syncserver'@'localhost'
Date: Sat, 25 Oct 2025 18:36:46 +0000
Message-ID: <455602.c3447060669@nixpkgs.nixlore.dev>
In-Reply-To: <455602@nixpkgs.nixlore.dev>
References: <455602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455602#issuecomment-3447060669
X-GitHub-Login: CrumblyLiquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just figured out that creating a new user in mariaDB with a normal password and manually setting `settings.storage.database_url` and `settings.tokenserver.database_url` will work correctly.

Configuration snippet:
```
    settings = {
      storage = {
        database_url = "mysql://ffsync:password@localhost/ffsyncdb";
      };
      tokenserver = {
        database_url = "mysql://ffsync:password@localhost/ffsyncdb";
      };
    };
```

So it seems like it's an issue with the `unix_socket` authentication but I'm not well versed in either Nix or mysql/mariaDB to be able to actually debug the issue.
