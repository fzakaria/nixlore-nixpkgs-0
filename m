From: "gileri" <gileri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/bitmagnet: failed with result 'dependency'
Date: Wed, 24 Jun 2026 22:40:38 +0000
Message-ID: <529178.c4794250715@nixpkgs.nixlore.dev>
In-Reply-To: <529178@nixpkgs.nixlore.dev>
References: <529178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529178#issuecomment-4794250715
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running a pretty simple test (see below) indicates that the service seem to start correctly on a fresh machine.
Can you:

* Check the status of network.target, postgresql.target/service around bitmagnet startup.
* Share all relevant journald logs around the startup of bitmagnet

`Dependency failed for bitmagnet.service` would indicate that either network.target or postgresql were not available, stopping the unit.
```
{
  name = "bitmagnet";

  containers.container =
    { ... }:
    {
      # imports = [ common/user-account.nix ];
      services.bitmagnet.enable = true;
    };

  testScript = ''
    container.wait_for_unit("bitmagnet.service")
    container.wait_for_open_port(3333)
  '';
}
```
Logs
```
container # [ 1063.317027] container systemd[1]: Startup finished in 5.752s.
container: (finished: waiting for unit bitmagnet.service, in 6.64 seconds)
container: waiting for TCP port 3333 on localhost
container # [ 1064.059900] container bitmagnet[358]: INFO        migrator        migrations/migrator.go:70        checking and applying migrations...
container # [ 1064.060144] container postgres[376]: [376] ERROR:  relation "goose_db_version" does not exist at character 36
container # [ 1064.060144] container postgres[376]: [376] STATEMENT:  SELECT version_id, is_applied from goose_db_version ORDER BY id DESC
container # [ 1064.180402] container bitmagnet[358]: INFO        migrator        migrations/logger.go:36        goose: successfully migrated database to version: 20
container # [ 1064.190737] container bitmagnet[358]: INFO        worker/worker.go:217        started worker        {"key": "queue_server"}
container # [ 1064.191136] container bitmagnet[358]: INFO        worker/worker.go:217        started worker        {"key": "dht_crawler"}
container # [ 1064.191656] container bitmagnet[358]: WARN        dht_crawler        dhtcrawler/bootstrap.go:22        failed to resolve bootstrap node address: lookup router.utorrent.com: no such host
container # [ 1064.191684] container bitmagnet[358]: WARN        v2@v2.17.2/request.go:1063        Get "https://api.themoviedb.org/3/authentication?api_key=": dial tcp: lookup api.themoviedb.org: no such host, Attempt 1
container # [ 1064.191768] container bitmagnet[358]: WARN        dht_crawler        dhtcrawler/bootstrap.go:22        failed to resolve bootstrap node address: lookup router.bittorrent.com: no such host
container # [ 1064.191866] container bitmagnet[358]: WARN        dht_crawler        dhtcrawler/bootstrap.go:22        failed to resolve bootstrap node address: lookup dht.transmissionbt.com: no such host
container # [ 1064.191965] container bitmagnet[358]: WARN        dht_crawler        dhtcrawler/bootstrap.go:22        failed to resolve bootstrap node address: lookup dht.aelitis.com: no such host
container # [ 1064.192069] container bitmagnet[358]: WARN        dht_crawler        dhtcrawler/bootstrap.go:22        failed to resolve bootstrap node address: lookup router.silotis.us: no such host
container # [ 1064.192160] container bitmagnet[358]: WARN        dht_crawler        dhtcrawler/bootstrap.go:22        failed to resolve bootstrap node address: lookup dht.libtorrent.org: no such host
container # [ 1064.193230] container bitmagnet[358]: INFO        worker/worker.go:217        started worker        {"key": "http_server"}
Connection to localhost (::1) 3333 port [tcp/dec-notes] succeeded!
container: (finished: waiting for TCP port 3333 on localhost, in 1.01 seconds)
(finished: run the VM test script, in 7.65 seconds)
test script finished in 7.78s
```
