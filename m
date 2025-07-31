From: "janfrode" <janfrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: static-web-server: no way to order advanced options
Date: Thu, 31 Jul 2025 17:42:32 +0000
Message-ID: <429893.c3140834719@nixpkgs.nixlore.dev>
In-Reply-To: <429893@nixpkgs.nixlore.dev>
References: <429893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429893#issuecomment-3140834719
X-GitHub-Login: janfrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized, maybe the problem is rather that there's a missing [advanced] section. I.e. this almost works:

```
  services.static-web-server = {
    enable = true;
    listen = "[::]:8088";
    root = "/srv/www";

    configuration = {
      general = {
        directory-listing = false;
      };
      advanced = {
        headers = [
          {
            source = "/.well-known/openpgpkey/*";
            headers = "{ Access-Control-Allow-Origin = * }";
          }
        ];
      };
      };
  };

```

as it generates the following config:

```
[[advanced.headers]]
headers = "{ Access-Control-Allow-Origin = * }"
source = "/.well-known/openpgpkey/*"

[general]
directory-listing = false
```

which should have been:

```
[advanced]

[[advanced.headers]]
headers = "{ Access-Control-Allow-Origin = * }"
source = "/.well-known/openpgpkey/*"

[general]
directory-listing = false
```
