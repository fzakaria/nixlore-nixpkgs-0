From: "Aras14HD" <Aras14HD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.automx2: 2026.0 -> 2026.1
Date: Tue, 17 Nov 2026 15:10:30 +0000
Message-ID: <495360.c6952030746@nixpkgs.nixlore.dev>
In-Reply-To: <495360@nixpkgs.nixlore.dev>
References: <495360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495360#issuecomment-6952030746
X-GitHub-Login: Aras14HD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since @Twey didn't respond and hasn't been active on github at all since july, I took it on myself to test (would also be ok to add myself as a maintainer).

I set up a python environment,
```nix
let
  pkgs = import (./.) {};
in pkgs.mkShell {
  packages = [
    (pkgs.python3.withPackages (python-pkgs: with python-pkgs; [
      # select Python packages here
      flask
      automx2
    ]))
  ];
}
```
ran the flask app
```sh
AUTOMX2_CONF=automx2conf
FLASK_APP=automx2.server:app
FLASK_CONFIG=production
flask run --host=127.0.0.1 --port=4243
```
where the contents of `automx2conf` are:
```toml
[automx2]
loglevel = WARNING
db_uri = sqlite:///:memory:
proxy_count = 1
```
then populated the database with sample data
`curl -X GET http://127.0.0.1:4243/initdb/`

and tested the response.
`curl 'http://127.0.0.1:4243/mail/config-v1.1.xml?emailaddress=user@example.com`

Everything worked as it should.

However there is one thing to note before merging. This update is a breaking change, as it introduces V2 of the json database configuration, which is also used as freeform in the service, making it a breaking change for that as well.
