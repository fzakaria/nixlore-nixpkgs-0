From: "munnik" <munnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql17Packages.timescaledb_toolkit: could not access file "$libdir/timescaledb_toolkit": No such file or directory
Date: Wed, 15 Apr 2026 07:37:18 +0000
Message-ID: <508286.c4250132988@nixpkgs.nixlore.dev>
In-Reply-To: <508286@nixpkgs.nixlore.dev>
References: <508286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508286#issuecomment-4250132988
X-GitHub-Login: munnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config I'm using is below, the postgresql instance is created in a nixos container (I guess that shouldn't really matter). The `package` is `postgresql-17`.
Which files should I expect in the `/lib` directory?

```nix
services.postgresql = {
  enable = true;
  inherit (server) package;
  inherit dataDir;
  identMap = lib.mkForce ''
    superuser_map      root      postgres
    superuser_map      postgres  postgres
  '';
  authentication = ''
    local all all peer map=superuser_map
    hostnossl all all localhost scram-sha-256
    hostnossl all all samenet scram-sha-256
    hostnossl all all 10.24.0.0/16 scram-sha-256
  '';
  extensions =
    ps: with ps; [
      pg_cron
      postgis
      timescaledb
      timescaledb_toolkit
      plpython3
    ];
  enableTCPIP = true;
  settings = {
    shared_preload_libraries = "timescaledb,pg_stat_statements";

    # Connectivity
    superuser_reserved_connections = 3;

    # https://vadosware.io/post/everything-ive-seen-on-optimizing-postgres-on-zfs-on-linux/#zfs-related-tunables-on-the-postgres-side
    full_page_writes = "off";

    # provided by timescaledb-tune and pgconfig.org (DW)
    #
    # memory configuration
    shared_buffers = if tuneForServer then "75GB" else "4GB";
    effective_cache_size = if tuneForServer then "225GB" else "12GB";
    work_mem = if tuneForServer then "307MB" else "6MB";
    maintenance_work_mem = "15GB";
    # checkpoint related configuration
    min_wal_size = if tuneForServer then "4GB" else "512MB";
    max_wal_size = if tuneForServer then "16GB" else "1GB";
    checkpoint_completion_target = 0.9;
    wal_buffers = if tuneForServer then "64MB" else "16MB";
    # network related configuration
    max_connections = if tuneForServer then 500 else 100;
    # storage configuration
    random_page_cost = 1.8;
    effective_io_concurrency = 200;
    maintenance_io_concurrency = 200;
    io_method = lib.mkIf (lib.toInt (lib.versions.major server.package.version) >= 18) "worker";
    io_workers = lib.mkIf (lib.toInt (lib.versions.major server.package.version) >= 18) (
      if tuneForServer then 26 else 3
    );
    io_max_combine_limit = lib.mkIf (lib.toInt (lib.versions.major server.package.version) >= 18) 128;
    io_max_concurrency = lib.mkIf (lib.toInt (lib.versions.major server.package.version) >= 18) 256;
    file_copy_method = lib.mkIf (lib.toInt (lib.versions.major server.package.version) >= 18) "copy";
    # worker processes configuration
    max_worker_processes = if tuneForServer then 64 else 25;
    max_parallel_workers_per_gather = if tuneForServer then 32 else 3;
    max_parallel_workers = if tuneForServer then 64 else 6;
    # other configuration
    default_statistics_target = 100;
    max_locks_per_transaction = if tuneForServer then 1024 else 256;
    autovacuum_max_workers = 10;
    autovacuum_naptime = 10;
    "timescaledb.max_background_workers" = 16;
  };
};
```
