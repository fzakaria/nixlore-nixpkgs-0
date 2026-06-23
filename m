From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: fix default MySQL/Percona Server insecure authentication
Date: Tue, 23 Jun 2026 16:12:04 +0000
Message-ID: <534254.c4781156836@nixpkgs.nixlore.dev>
In-Reply-To: <534254@nixpkgs.nixlore.dev>
References: <534254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534254#issuecomment-4781156836
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this broke `nixosTests.mysql.mysql84` which is not referenced in passthru.tests. I'm already working on a fix.
```
$ nix-build -A nixosTests.mysql.mysql84 https://github.com/NixOS/nixpkgs/archive/1d6947077ee22cd86c0fb7df112f8cfa211ab374.tar.gz
[…]
mariadb_84 # [   18.826448] mysql-post-start[1390]: Creating initial database: testdb3
mariadb_84 # [   18.938228] mysql-post-start[1402]: ERROR 1698 (28000): Access denied for user 'root'@'localhost'
mariadb_84 # [   18.943425] systemd[1]: mysql.service: Control process exited, code=exited, status=1/FAILURE
mariadb_84 # [   18.946619] mysql-start[1296]: 2026-06-23T16:06:42.715780Z 0 [System] [MY-013172] [Server] Received SHUTDOWN from user <via user signal>. Shutting down mysqld (Version: 8.4.9).
mariadb_84 # [   19.706861] mysql-start[1296]: 2026-06-23T16:06:43.475604Z 0 [System] [MY-010910] [Server] /nix/store/x6laiw890knxh2czg0qy0095aaad9y10-mysql-8.4.9/bin/mysqld: Shutdown complete (mysqld 8.4
.9)  Source distribution.
mariadb_84 # [   19.711760] mysql-start[1296]: 2026-06-23T16:06:43.475638Z 0 [System] [MY-015016] [Server] MySQL Server - end.
mariadb_84 # [   19.735519] systemd[1]: mysql.service: Failed with result 'exit-code'.
mariadb_84 # [   19.738727] systemd[1]: Failed to start MySQL Server.
mariadb_84 # [   19.741238] systemd[1]: mysql.service: Consumed 4.835s CPU time over 9.857s wall clock time, 481.3M memory peak, 30.2M read from disk, 229.1M written to disk.
mariadb_84 # [   19.747448] systemd[1]: Reached target Multi-User System.
mariadb_84 # [   19.749216] systemd[1]: Startup finished in 981ms (kernel) + 3.918s (initrd) + 14.848s (userspace) = 19.748s.
```
(the test name is also misleading)
