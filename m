From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rss-bridge-cli: throws `The FileCache path is not writable: lib/../cache/` on invocation
Date: Thu, 11 Jun 2026 11:16:23 +0000
Message-ID: <467012.c4679956569@nixpkgs.nixlore.dev>
In-Reply-To: <467012@nixpkgs.nixlore.dev>
References: <467012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467012#issuecomment-4679956569
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I have exactly the same error for _rss-bridge_, maybe @dawidsowa @Mynacol can help here?
I use unstable and this config:
```nix
rss-bridge = {
        enable = true;
        pool = "rss-bridge";
        config = {
          system = {
            enabled_bridges = [ "*" ];
            timezone = "Europe/Berlin";
          };
          logging.file_level = "WARNING";
          cache = {
            custom_timeout = true;
            type = "sqlite";
          };
          SQLiteCache.file = "${config.services.rss-bridge.config.FileCache.path}/cache.sqlite";
          admin.donations = false;
          error = {
            output = "http";
            report_limit = 5;
          };
        };
      };
```
https://github.com/user-attachments/assets/8c1aadf1-ef9f-4545-a1d0-5450de4bcc33
