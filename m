From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: fix incorrect changelogs
Date: Wed, 12 Aug 2026 11:56:57 +0000
Message-ID: <514132.c5266485838@nixpkgs.nixlore.dev>
In-Reply-To: <514132@nixpkgs.nixlore.dev>
References: <514132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514132#issuecomment-5266485838
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tlclient` looks valid, and works  in a browser and `curl`, although it fails with python-requests

`meta.changelog` evaulates to https://www.cendio.com/thinlinc/docs/relnotes/4.20.0/, python test simulates https://gist.github.com/Sigmanificient/8840d5a6ff96bbca1d2d95a2f3eba2a4/#file-links_check-py-L28
```
$ nix eval .#legacyPackages.x86_64-linux.tlclient.meta.changelog
"https://www.cendio.com/thinlinc/docs/relnotes/4.20.0/"
$ curl -I --follow https://www.cendio.com/thinlinc/docs/relnotes/4.20.0/
HTTP/2 301
server: nginx
[snip]
location: https://www.cendio.com/thinlinc/docs/relnotes/?version=4.20.0
[snip]

HTTP/2 200
server: nginx
date: Wed, 12 Aug 2026 11:52:16 GMT
content-type: text/html; charset=UTF-8
[snip]

$ python3 -c 'import requests; print(requests.get("https://www.cendio.com/thinlinc/docs/relnotes/4.20.0/", timeout=10, allow_redirects=True))'
<Response [403]>
```
