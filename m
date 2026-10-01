From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ejabberd:_26.07_=E2=86=92_26.09?=
Date: Thu, 01 Oct 2026 16:17:28 +0000
Message-ID: <568271.c5935583417@nixpkgs.nixlore.dev>
In-Reply-To: <568271@nixpkgs.nixlore.dev>
References: <568271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568271#issuecomment-5935583417
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here's more of the log from the aarch64-linux failure. not sure if this is a blocker or not.
```
 [2mserver # [  158.903743] postgresql-pre-start[719]: selecting default time zone ... UTC [0m
 [2mserver # [  159.134996] postgresql-pre-start[719]: creating configuration files ... ok [0m
 [2mserver # [  187.191026] postgresql-pre-start[719]: running bootstrap script ... ok [0m
 [2mserver # [  205.055578] systemd[1]:  [0;1;33m [0;1;38:5:185mpostgresql.service: start-pre operation timed out. Terminating. [0m [0m
 [2mserver # [  245.817145] ejabberdctl[777]: 2026-10-01 15:48:15.968498+00:00  [1;49;95m [1;49;92m[info]  [0;49;95m [0mLoading configuration from /nix/store/mfrvqsy394plpi40nibqw749r2xl07xf-ejabberd.yml [0m [0m
 [2mserver # [  254.351024] ejabberdctl[777]: 2026-10-01 15:48:27.129933+00:00  [1;49;95m [1;49;93m[warning]  [0;49;95m [0;49;93mOption 'new_sql_schema' is deprecated and was automatically replaced by 'sql_schema_multihost'. Please adjust your configuration file accordingly. Hint: run `ejabberdctl dump-config` command to view current configuration as it is seen by ejabberd. [0m [0m
 [2mserver # [  307.114146] postgresql-pre-start[719]: performing post-bootstrap initialization ... ok [0m
 [2mserver # [  308.481567] systemd-logind[515]: Watching system buttons on /dev/input/event0 (gpio-keys) [0m
 [2mserver # [  318.959661] postgresql-pre-start[719]: syncing data to disk ... ok [0m
 [2mserver # [  319.026263] postgresql-pre-start[719]: initdb: warning: enabling "trust" authentication for local connections [0m
 [2mserver # [  319.303267] postgresql-pre-start[719]: initdb: hint: You can change this by editing pg_hba.conf or using the option -A, or --auth-local and --auth-host, the next time you run initdb. [0m
 [2mserver # [  319.810404] postgresql-pre-start[719]: Success. You can now start the database server using: [0m
 [2mserver # [  320.461055] postgresql-pre-start[719]:     pg_ctl -D /var/lib/postgresql/18 -l logfile start [0m
 [2mserver # [  321.443850] systemd[1]:  [0;1;33m [0;1;38:5:185mpostgresql.service: Failed with result 'timeout'. [0m [0m
 [2mserver # [  321.570604] systemd[1]:  [0;1;31mFailed to start PostgreSQL Server. [0m [0m
 [2mserver # [  321.682251] systemd[1]:  [0;1;33m [0;1;38:5:185mDependency failed for PostgreSQL Setup Scripts. [0m [0m
 [2mserver # [  321.891885] systemd[1]:  [0;1;33m [0;1;38:5:185mDependency failed for PostgreSQL. [0m [0m
 [2mserver # [  322.822644] systemd[1]:  [0;1;33m [0;1;38:5:185mDependency failed for Movim setup: .env file, databases init, cache reload. [0m [0m
 [2mserver # [  323.322553] systemd[1]:  [0;1;33m [0;1;38:5:185mDependency failed for Movim daemon. [0m [0m
 [2mserver # [  323.773197] systemd[1]:  [0;1;39mmovim.service: Job movim.service/start failed with result 'dependency'. [0m [0m
 [2mserver # [  324.285297] systemd[1]:  [0;1;33m [0;1;38:5:185mDependency failed for PHP FastCGI Process Manager service for pool movim. [0m [0m
 [2mserver # [  324.991962] systemd[1]:  [0;1;39mphpfpm-movim.service: Job phpfpm-movim.service/start failed with result 'dependency'. [0m [0m
 [2mserver # [  325.489203] systemd[1]:  [0;1;39mmovim-data-setup.service: Job movim-data-setup.service/start failed with result 'dependency'. [0m [0m
 [2mserver # [  326.063451] systemd[1]:  [0;1;39mpostgresql.target: Job postgresql.target/start failed with result 'dependency'. [0m [0m
 [2mserver # [  326.530552] systemd[1]:  [0;1;39mpostgresql-setup.service: Job postgresql-setup.service/start failed with result 'dependency'. [0m [0m
 [2mserver # [  327.117615] systemd[1]:  [0;1;39mpostgresql.service: Consumed 38.054s CPU time over 3min 56.579s wall clock time, 118M memory peak, 50.8M written to disk. [0m [0m
 [2mserver # [  327.479727] systemd[1]: postgresql.service: Scheduled restart job, restart counter is at 1. [0m
 [2mserver # [  327.608951] systemd[1]: Reached target PHP FastCGI Process manager pools target. [0m
 [2mserver # [  327.853480] systemd[1]: Starting H2O HTTP server... [0m
 [2mserver # [  328.315293] systemd[1]: Starting PostgreSQL Server... [0m
 [2mserver # [  349.337979] h2o[1368]: configuration OK [0m
 [2mserver # [  349.803793] ejabberdctl[777]: 2026-10-01 15:50:00.576639+00:00  [1;49;95m [1;49;31m[critical]  [0;49;95m [0;49;31mFailed to start ejabberd application: Exception occurred during configuration processing. This is most likely due to faulty/incompatible validator in third-party code. If you are not running any third-party code, please report the bug with ejabberd configuration file attached and the following stacktrace included: [0m
 [2mserver # [  349.815568] ejabberdctl[777]: ** exception exit: {timeout,{gen_server,call,[xmpp_config,compile,60000]}} [0m
 [2mserver # [  349.815660] ejabberdctl[777]:    in function  gen_server:call/3 (gen_server.erl:1301) [0m
 [2mserver # [  349.815709] ejabberdctl[777]:    in call from p1_options:compile/1 (p1_options.erl:84) [0m
 [2mserver # [  349.815759] ejabberdctl[777]:    in call from ejabberd_config:load_file/1 (/build/source/src/ejabberd_config.erl:827) [0m
 [2mserver # [  349.815784] ejabberdctl[777]:    in call from ejabberd_config:load/1 (/build/source/src/ejabberd_config.erl:91) [0m
 [2mserver # [  349.815791] ejabberdctl[777]:    in call from ejabberd_app:start/2 (/build/source/src/ejabberd_app.erl:50) [0m
 [2mserver # [  349.815814] ejabberdctl[777]:    in call from application_master:start_it_old/4 (application_master.erl:299) [0m [0m
 [2mserver # [  351.165996] systemd[1]: Started H2O HTTP server. [0m
 [2mserver # [  352.498581] systemd[1]:  [0;1;39mejabberd.service: Main process exited, code=exited, status=1/FAILURE [0m [0m
 [2mserver # [  354.203858] postgres[1389]: [1389] LOG:  starting PostgreSQL 18.6 on aarch64-unknown-linux-gnu, compiled by clang version 21.1.8, 64-bit [0m
 [2mserver # [  354.745340] ejabberd-post-start[726]: /nix/store/vr9s25zs3a8gvalfjc7afhl3lkvm37n1-unit-script-ejabberd-post-start/bin/ejabberd-post-start: line 5: kill: (725) - No such process [0m
 [2mserver # [  355.310858] systemd[1]:  [0;1;39mejabberd.service: Control process exited, code=exited, status=1/FAILURE [0m [0m
 [2mserver # [  355.907610] systemd[1]:  [0;1;33m [0;1;38:5:185mejabberd.service: Failed with result 'exit-code'. [0m [0m
 [2mserver # [  356.620223] postgres[1389]: [1389] LOG:  listening on IPv6 address "::1", port 5432 [0m
 [2mserver # [  356.994027] postgres[1389]: [1389] LOG:  listening on IPv4 address "127.0.0.1", port 5432 [0m
 [2mserver # [  357.215782] postgres[1389]: [1389] LOG:  listening on Unix socket "/run/postgresql/.s.PGSQL.5432" [0m
 [2mserver # [  357.928305] systemd[1]:  [0;1;31mFailed to start ejabberd server. [0m [0m
 [2mserver # [  358.123342] systemd[1]: ejabberd.service: Consumed 1min 25.810s CPU time over 4min 30.448s wall clock time, 129.8M memory peak, 20K written to disk, 8.1K incoming IP traffic, 8.3K outgoing IP traffic. [0m
 [2mserver # [  358.877797] postgres[1429]: [1429] LOG:  database system was shut down at 2026-10-01 15:49:18 GMT [0m
 [2mserver # [  359.405923] postgres[1389]: [1389] LOG:  database system is ready to accept connections [0m
 [2mserver # [  360.103337] systemd[1]: Started PostgreSQL Server. [0m
 [2mserver # [  360.538158] systemd[1]: Starting PostgreSQL Setup Scripts... [0m
 [2mserver # [  367.142294] h2o[1404]: start_server (pid:1404) starting now... [0m
 [2mserver # [  367.330316] h2o[1404]: starting new worker 1452 [0m
 [2mserver # [  368.863286] h2o[1452]: [INFO] raised RLIMIT_NOFILE to 524288 [0m
 [2mserver # [  370.014785] h2o[1452]: h2o server (pid:1452) is ready to serve requests with 1 threads [0m
 [2mserver # [  371.483999] mousedev: PS/2 mouse device common for all mice [0m
 [2mserver # [  373.194364] systemd-logind[515]: Watching system buttons on /dev/input/event1 (QEMU QEMU USB Keyboard) [0m
 [2mserver # [  374.371118] postgresql-setup-start[1467]: CREATE DATABASE [0m
 [2mserver # [  376.973559] postgresql-setup-start[1510]: CREATE ROLE [0m
 [2mserver # [  378.667889] postgresql-setup-start[1523]: ALTER DATABASE [0m
 [2mserver # [  379.052380] systemd[1]: Finished PostgreSQL Setup Scripts. [0m
 [2mserver # [  379.361944] systemd[1]: Reached target PostgreSQL. [0m
 [2mserver # [  379.452593] systemd[1]: Reached target Multi-User System. [0m
 [2mserver # [  379.519012] systemd[1]: Startup finished in 7.041s (kernel) + 27.017s (initrd) + 5min 45.140s (userspace) = 6min 19.199s. [0m
 [31m!!!  [0mTraceback (most recent call last):
 [31m!!!  [0m  File "<string>", line 3, in <module>
 [31m!!!  [0m    server.wait_for_unit("phpfpm-movim.service")
 [31m!!!  [0m
 [31m!!!  [0mRequestedAssertionFailed: unit "phpfpm-movim.service" is inactive and there are no pending jobs
 [1m [32mcleanup [0m
kill QemuMachine (pid 45)
 [2mserver # qemu-system-aarch64: terminating on signal 15 from pid 39 (/nix/store/81ag9nxz1flw3xjkv1vvqg8y2ipx2ins-python3-3.14.7/bin/python3.14) [0m
 [2mserver # [2026-10-01T15:50:34Z INFO  virtiofsd] Client disconnected, shutting down [0m
 [2mserver # [2026-10-01T15:50:34Z INFO  virtiofsd] Client disconnected, shutting down [0m
 [2mserver # [2026-10-01T15:50:34Z INFO  virtiofsd] Client disconnected, shutting down [0m
(finished: cleanup, in 0.05 seconds)
```
