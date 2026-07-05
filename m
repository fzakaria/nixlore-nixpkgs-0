From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osm2pgsql: 2.3.0 -> 2.3.1
Date: Sun, 05 Jul 2026 14:24:07 +0000
Message-ID: <538673.r4631458125@nixpkgs.nixlore.dev>
In-Reply-To: <538673@nixpkgs.nixlore.dev>
References: <538673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538673#pullrequestreview-4631458125
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Smoke tests:
```
[das-g@nixos:~/dev/nixpkgs]$ /nix/store/byny7y2zzax5851byymkyqrs20wr9h79-osm2pgsql-2.3.1/bin/osm2pgsql --version
osm2pgsql version 2.3.1
Build: Release
Compiled using the following library versions:
Libosmium 2.23.1
Proj 9.8.1
nlohmann JSON 3.12.0
Lua 5.2.4
```
```
[das-g@nixos:~/dev/nixpkgs]$ /nix/store/byny7y2zzax5851byymkyqrs20wr9h79-osm2pgsql-2.3.1/bin/osm2pgsql-expire --version
osm2pgsql-expire version 2.3.1
Build: Release
Compiled using the following library versions:
Libosmium 2.23.1
Proj 9.8.1
nlohmann JSON 3.12.0
Lua 5.2.4
```
```
[das-g@nixos:~/dev/nixpkgs]$ /nix/store/byny7y2zzax5851byymkyqrs20wr9h79-osm2pgsql-2.3.1/bin/osm2pgsql-gen --version
osm2pgsql-gen version 2.3.1
Build: Release
Compiled using the following library versions:
Libosmium 2.23.1
Proj 9.8.1
nlohmann JSON 3.12.0
Lua 5.2.4
OpenCV 4.13.0
potracelib 1.16
```
```
[das-g@nixos:~/dev/nixpkgs]$ /nix/store/byny7y2zzax5851byymkyqrs20wr9h79-osm2pgsql-2.3.1/bin/osm2pgsql-replication --version
usage: osm2pgsql-replication [-h] {init,update,status} ...
osm2pgsql-replication: error: unrecognized arguments: --version

[das-g@nixos:~/dev/nixpkgs]$ /nix/store/byny7y2zzax5851byymkyqrs20wr9h79-osm2pgsql-2.3.1/bin/osm2pgsql-replication -h
usage: osm2pgsql-replication [-h] {init,update,status} ...

Update an osm2pgsql database with changes from an OSM replication server.

This tool initialises the updating process by looking at the import file
or the newest object in the database. The state is then saved in a table
in the database. Subsequent runs download newly available data and apply
it to the database.

See the help of the `init` and `update` command for more information on
how to use osm2pgsql-replication.

options:
  -h, --help            show this help message and exit

available commands:
  {init,update,status}
    init                Initialise the replication process.
    update              Download newly available data and apply it to the database.
    status              Print information about the current replication status, optionally as JSON.

```

Reviewed-by: das-g <das-g@users.noreply.github.com>
