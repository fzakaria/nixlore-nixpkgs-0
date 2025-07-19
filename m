From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: 18.6.1 -> 18.7.1
Date: Sat, 19 Jul 2025 03:05:12 +0000
Message-ID: <426364.c3091449696@nixpkgs.nixlore.dev>
In-Reply-To: <426364@nixpkgs.nixlore.dev>
References: <426364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426364#issuecomment-3091449696
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test on `aarch64-linux` runs into a PostgreSQL startup timeout:
```
[...]
server # [  163.735025] postgresql-pre-start[909]: The files belonging to this database system will be owned by user "postgres".
server # [  163.779580] postgresql-pre-start[909]: This user must also own the server process.
server # [  163.978150] postgresql-pre-start[909]: The database cluster will be initialized with locale "en_US.UTF-8".
server # [  163.993443] postgresql-pre-start[909]: The default database encoding has accordingly been set to "UTF8".
server # [  163.995418] postgresql-pre-start[909]: The default text search configuration will be set to "english".
server # [  164.010216] postgresql-pre-start[909]: Data page checksums are disabled.
server # [  164.029229] postgresql-pre-start[909]: fixing permissions on existing directory /var/lib/postgresql/17 ... ok
server # [  164.161152] postgresql-pre-start[909]: creating subdirectories ... ok
server # [  164.205271] postgresql-pre-start[909]: selecting dynamic shared memory implementation ... posix
server # [  168.005602] postgresql-pre-start[909]: selecting default "max_connections" ... 100
server # [  170.889694] postgresql-pre-start[909]: selecting default "shared_buffers" ... 128MB
[...]
server # [  234.597709] postgresql-pre-start[909]: selecting default time zone ... UTC
server # [  234.733062] postgresql-pre-start[909]: creating configuration files ... ok
server # [  254.634564] postgresql-pre-start[909]: running bootstrap script ... ok
[...]
server # [  297.193053] postgresql-pre-start[909]: performing post-bootstrap initialization ... ok
server # [  302.237420] postgresql-pre-start[909]: syncing data to disk ... ok
server # [  302.247444] postgresql-pre-start[909]: initdb: warning: enabling "trust" authentication for local connections
server # [  302.261910] postgresql-pre-start[909]: initdb: hint: You can change this by editing pg_hba.conf or using the option -A, or --auth-local and --auth-host, the next time you run initdb.
server # [  302.263769] postgresql-pre-start[909]: Success. You can now start the database server using:
server # [  302.271174] postgresql-pre-start[909]:     pg_ctl -D /var/lib/postgresql/17 -l logfile start
server # [  302.798616] systemd[1]: postgresql.service: Failed with result 'timeout'.
server # [  302.835286] systemd[1]: Failed to start PostgreSQL Server.
server # [  302.877599] systemd[1]: Dependency failed for PostgreSQL.
server # [  302.908856] systemd[1]: Dependency failed for atuin server.
server # [  302.911590] systemd[1]: atuin.service: Job atuin.service/start failed with result 'dependency'.
server # [  302.934633] systemd[1]: postgresql.target: Job postgresql.target/start failed with result 'dependency'.
server # [  302.954684] systemd[1]: Dependency failed for PostgreSQL Setup Scripts.
server # [  302.970238] systemd[1]: postgresql-setup.service: Job postgresql-setup.service/start failed with result 'dependency'.
server # [  302.998669] systemd[1]: postgresql.service: Consumed 44.220s CPU time, 94.3M memory peak, 48M written to disk.
[...]
```

Increasing `systemd.services.postgresql.serviceConfig.TimeoutStartSec` leads to a successful test:
```
[...]
server # [  165.594564] postgresql-pre-start[916]: The files belonging to this database system will be owned by user "postgres".
server # [  165.613015] postgresql-pre-start[916]: This user must also own the server process.
server # [  165.748948] postgresql-pre-start[916]: The database cluster will be initialized with locale "en_US.UTF-8".
server # [  165.750688] postgresql-pre-start[916]: The default database encoding has accordingly been set to "UTF8".
server # [  165.752042] postgresql-pre-start[916]: The default text search configuration will be set to "english".
server # [  165.774312] postgresql-pre-start[916]: Data page checksums are disabled.
server # [  165.780994] postgresql-pre-start[916]: fixing permissions on existing directory /var/lib/postgresql/17 ... ok
server # [  165.873583] postgresql-pre-start[916]: creating subdirectories ... ok
server # [  165.913062] postgresql-pre-start[916]: selecting dynamic shared memory implementation ... posix
server # [  169.129287] postgresql-pre-start[916]: selecting default "max_connections" ... 100
server # [  171.614700] postgresql-pre-start[916]: selecting default "shared_buffers" ... 128MB
[...]
server # [  237.730703] postgresql-pre-start[916]: selecting default time zone ... UTC
server # [  237.816874] postgresql-pre-start[916]: creating configuration files ... ok
server # [  257.375840] postgresql-pre-start[916]: running bootstrap script ... ok
[...]
server # [  294.100317] postgresql-pre-start[916]: performing post-bootstrap initialization ... ok
server # [  299.477496] postgresql-pre-start[916]: syncing data to disk ... ok
server # [  299.519518] postgresql-pre-start[916]: initdb: warning: enabling "trust" authentication for local connections
server # [  299.554271] postgresql-pre-start[916]: initdb: hint: You can change this by editing pg_hba.conf or using the option -A, or --auth-local and --auth-host, the next time you run initdb.
server # [  299.565569] postgresql-pre-start[916]: Success. You can now start the database server using:
server # [  299.568118] postgresql-pre-start[916]:     pg_ctl -D /var/lib/postgresql/17 -l logfile start
server # [  303.193261] postgres[1202]: [1202] LOG:  starting PostgreSQL 17.5 on aarch64-unknown-linux-gnu, compiled by clang version 19.1.7, 64-bit
server # [  303.441661] postgres[1202]: [1202] LOG:  listening on IPv6 address "::1", port 5432
server # [  303.461663] postgres[1202]: [1202] LOG:  listening on IPv4 address "127.0.0.1", port 5432
server # [  303.485156] postgres[1202]: [1202] LOG:  listening on Unix socket "/run/postgresql/.s.PGSQL.5432"
server # [  303.872428] postgres[1213]: [1213] LOG:  database system was shut down at 2025-07-19 02:55:21 GMT
server # [  304.161992] postgres[1202]: [1202] LOG:  database system is ready to accept connections
server # [  304.311628] systemd[1]: Started PostgreSQL Server.
server # [  304.423175] systemd[1]: Starting PostgreSQL Setup Scripts...
server # [  310.137935] postgresql-setup-start[1233]: CREATE DATABASE
server # [  311.743863] postgresql-setup-start[1247]: CREATE ROLE
server # [  312.477156] postgresql-setup-start[1249]: ALTER ROLE
server # [  313.231337] postgresql-setup-start[1255]: ALTER DATABASE
server # [  313.491929] systemd[1]: Finished PostgreSQL Setup Scripts.
server # [  313.538069] systemd[1]: Reached target PostgreSQL.
[...]
```
