From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.mediawiki.postgresql
Date: Sat, 17 Jan 2026 03:32:59 +0000
Message-ID: <480903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480903
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-build -A nixosTests.mediawiki.postgresql` on latest master

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/319317979

### Relevant log output
```console
machine # [   15.656548] postgresql-pre-start[822]: selecting default time zone ... UTC
machine # [   15.663513] postgresql-pre-start[822]: creating configuration files ... ok
machine # [   16.103510] postgresql-pre-start[822]: running bootstrap script ... ok
machine # [   16.873953] dhcpcd[740]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [   16.876901] dhcpcd[740]: eth0: adding route to 10.0.2.0/24
machine # [   16.879200] dhcpcd[740]: eth0: adding default route via 10.0.2.2
machine # [   17.225895] systemd[1]: Started DHCP Client.
machine # [   17.667286] postgresql-pre-start[822]: performing post-bootstrap initialization ... ok
machine # [   18.172147] postgresql-pre-start[822]: syncing data to disk ... ok
machine # [   18.174912] postgresql-pre-start[822]: initdb: warning: enabling "trust" authentication for local connections
machine # [   18.178940] postgresql-pre-start[822]: initdb: hint: You can change this by editing pg_hba.conf or using the option -A, or --auth-local and --auth-host, the next time you run initdb.
machine # [   18.184588] postgresql-pre-start[822]: Success. You can now start the database server using:
machine # [   18.188233] postgresql-pre-start[822]:     pg_ctl -D /var/lib/postgresql/17 -l logfile start
machine # [   18.348441] postgres[951]: [951] LOG:  starting PostgreSQL 17.7 on x86_64-pc-linux-gnu, compiled by clang version 20.1.8, 64-bit
machine # [   18.360744] postgres[951]: [951] LOG:  listening on IPv6 address "::1", port 5432
machine # [   18.363698] postgres[951]: [951] LOG:  listening on IPv4 address "127.0.0.1", port 5432
machine # [   18.389909] postgres[951]: [951] LOG:  listening on Unix socket "/run/postgresql/.s.PGSQL.5432"
machine # [   18.432519] postgres[960]: [960] LOG:  database system was shut down at 2026-01-17 03:26:13 GMT
machine # [   18.467642] postgres[951]: [951] LOG:  database system is ready to accept connections
machine # [   18.489511] systemd[1]: Started PostgreSQL Server.
machine # [   18.499209] systemd[1]: Starting PostgreSQL Setup Scripts...
machine # [   18.803192] postgresql-setup-start[977]: CREATE DATABASE
machine # [   18.854200] postgresql-setup-start[982]: CREATE ROLE
machine # [   18.890192] postgresql-setup-start[984]: ALTER DATABASE
machine # [   18.899300] systemd[1]: Finished PostgreSQL Setup Scripts.
machine # [   18.904670] systemd[1]: Reached target PostgreSQL.
machine # [   18.911757] systemd[1]: Starting Apache HTTPD...
machine # [   18.915206] systemd[1]: Starting mediawiki-init.service...
machine # [   19.366123] systemd[1]: httpd.service: Can't open PID file '/run/httpd/httpd.pid' (yet?) after start: No such file or directory
machine # [   19.382955] systemd[1]: Started Apache HTTPD.
machine # [   23.250495] mediawiki-init-start[1187]: PHP 8.3.29 is installed.
machine # [   23.255662] mediawiki-init-start[1187]: ICU 73.2 is installed (supports Unicode 15.0.0).
machine # [   23.311740] mediawiki-init-start[1187]: Warning: Could not find APCu. Object caching is not enabled.
machine # [   23.334330] mediawiki-init-start[1187]: GNU diff3 text comparison utility not found. You can ignore this for now, but might run into edit conflicts more frequently.
machine # [   23.340250] mediawiki-init-start[1187]: Found GD graphics library built-in. Image thumbnailing will be enabled if you enable uploads.
machine # [   23.346198] mediawiki-init-start[1187]: Git version control software not found. You can ignore this for now. Note Special:Version will not display commit hashes.
machine # [   23.352327] mediawiki-init-start[1187]: Using server name "http://localhost".
machine # [   23.355691] mediawiki-init-start[1187]: Using server URL "http://localhost/".
machine # [   23.358936] mediawiki-init-start[1187]: Warning: Your default directory for uploads (/nix/store/li2dlfcxrszkdqnc2pvv2v4fr528ip2f-mediawiki-full-1.45.0/share/mediawiki/images/) is not checked for vulnerability to arbitrary script execution during the CLI install.
machine # [   23.474568] mediawiki-init-start[1187]: Warning: Because of a connection error, it was not possibly to verify that images in your uploads directory, respond with the HTTP header X-Content-Type-Options: nosniff to protect browsers from potentially unsafe files. It is highly recommended to configure appropriate response headers on your webserver before enabling uploads.
machine # [   23.485299] mediawiki-init-start[1187]: The environment has been checked. You can install MediaWiki.
machine # [   23.516379] mediawiki-init-start[1187]: Including extensions... done
machine # [   23.524146] mediawiki-init-start[1187]: Setting up database... [18e2296325afbc4e30c81a20] [no req]   TypeError: MediaWiki\Installer\PostgresInstaller::openConnectionToAnyDB(): Argument #2 ($password) must be of type string, null given, called in /nix/store/li2dlfcxrszkdqnc2pvv2v4fr528ip2f-mediawiki-full-1.45.0/share/mediawiki/includes/installer/PostgresInstaller.php on line 120
machine # [   23.538919] mediawiki-init-start[1187]: Backtrace:
machine # [   23.542254] mediawiki-init-start[1187]: from /nix/store/li2dlfcxrszkdqnc2pvv2v4fr528ip2f-mediawiki-full-1.45.0/share/mediawiki/includes/installer/PostgresInstaller.php(159)
machine # [   23.549159] mediawiki-init-start[1187]: #0 /nix/store/li2dlfcxrszkdqnc2pvv2v4fr528ip2f-mediawiki-full-1.45.0/share/mediawiki/includes/installer/PostgresInstaller.php(120): MediaWiki\Installer\PostgresInstaller->openConnectionToAnyDB(string, null)
machine # [   23.556712] mediawiki-init-start[1187]: #1 /nix/store/li2dlfcxrszkdqnc2pvv2v4fr528ip2f-mediawiki-full-1.45.0/share/mediawiki/includes/installer/DatabaseInstaller.php(149): MediaWiki\Installer\PostgresInstaller->openConnection(string)
machine # [   23.563652] mediawiki-init-start[1187]: #2 /nix/store/li2dlfcxrszkdqnc2pvv2v4fr528ip2f-mediawiki-full-1.45.0/share/mediawiki/includes/installer/NetworkedDatabaseCreator.php(21): MediaWiki\Installer\DatabaseInstaller->getConnection(string)
machine # [   23.570679] mediawiki-init-start[1187]: #3 /nix/store/li2dlfcxrszkdqnc2pvv2v4fr528ip2f-mediawiki-full-1.45.0/share/mediawiki/includes/installer/Task/CreateDatabaseTask.php(27): MediaWiki\Installer\NetworkedDatabaseCreator->existsLocally(string)
machine # [   23.577865] mediawiki-init-start[1187]: #4 /nix/store/li2dlfcxrszkdqnc2pvv2v4fr528ip2f-mediawiki-full-1.45.0/share/mediawiki/includes/installer/Task/TaskRunner.php(155): MediaWiki\Installer\Task\CreateDatabaseTask->execute()
machine # [   23.584861] mediawiki-init-start[1187]: #5 /nix/store/li2dlfcxrszkdqnc2pvv2v4fr528ip2f-mediawiki-full-1.45.0/share/mediawiki/includes/installer/Task/TaskRunner.php(52): MediaWiki\Installer\Task\TaskRunner->runTask(MediaWiki\Installer\Task\CreateDatabaseTask)
machine # [   23.592862] mediawiki-init-start[1187]: #6 /nix/store/li2dlfcxrszkdqnc2pvv2v4fr528ip2f-mediawiki-full-1.45.0/share/mediawiki/includes/installer/Installer.php(1471): MediaWiki\Installer\Task\TaskRunner->execute()
machine # [   23.599500] mediawiki-init-start[1187]: #7 /nix/store/li2dlfcxrszkdqnc2pvv2v4fr528ip2f-mediawiki-full-1.45.0/share/mediawiki/includes/installer/CliInstaller.php(212): MediaWiki\Installer\Installer->performInstallation(Closure, Closure)
machine # [   23.606629] mediawiki-init-start[1187]: #8 /nix/store/li2dlfcxrszkdqnc2pvv2v4fr528ip2f-mediawiki-full-1.45.0/share/mediawiki/maintenance/install.php(207): MediaWiki\Installer\CliInstaller->execute()
machine # [   23.612869] mediawiki-init-start[1187]: #9 /nix/store/li2dlfcxrszkdqnc2pvv2v4fr528ip2f-mediawiki-full-1.45.0/share/mediawiki/maintenance/includes/MaintenanceRunner.php(696): CommandLineInstaller->execute()
machine # [   23.619267] mediawiki-init-start[1187]: #10 /nix/store/li2dlfcxrszkdqnc2pvv2v4fr528ip2f-mediawiki-full-1.45.0/share/mediawiki/maintenance/doMaintenance.php(88): MediaWiki\Maintenance\MaintenanceRunner->run()
machine # [   23.625833] mediawiki-init-start[1187]: #11 /nix/store/li2dlfcxrszkdqnc2pvv2v4fr528ip2f-mediawiki-full-1.45.0/share/mediawiki/maintenance/install.php(278): require_once(string)
machine # [   23.631518] mediawiki-init-start[1187]: #12 {main}
machine # [   23.643286] systemd[1]: mediawiki-init.service: Main process exited, code=exited, status=255/EXCEPTION
machine # [   23.655617] systemd[1]: mediawiki-init.service: Failed with result 'exit-code'.
machine # [   23.662252] systemd[1]: Failed to start mediawiki-init.service.
machine # [   23.665675] systemd[1]: mediawiki-init.service: Consumed 1.206s CPU time, 79.6M memory peak, 1.5K incoming IP traffic, 559B outgoing IP traffic.
machine # [   23.671868] systemd[1]: Starting PHP FastCGI Process Manager service for pool mediawiki...
machine # [   23.884637] php-fpm[1209]: [17-Jan-2026 03:26:19] NOTICE: systemd watchdog configured to 7.5sec
machine # [   23.897393] php-fpm[1209]: [NOTICE] fpm is running, pid 1209
machine # [   23.909709] php-fpm[1209]: [NOTICE] ready to handle connections
machine # [   23.916611] systemd[1]: Started PHP FastCGI Process Manager service for pool mediawiki.
machine # [   23.919728] php-fpm[1209]: [NOTICE] systemd monitor interval set to 7500ms
machine # [   23.922653] systemd[1]: Reached target PHP FastCGI Process manager pools target.
machine # [   23.925625] systemd[1]: Reached target Multi-User System.
machine # [   23.927880] systemd[1]: Startup finished in 4.300s (kernel) + 19.611s (userspace) = 23.911s.
machine: (finished: waiting for unit phpfpm-mediawiki.service, in 25.86 seconds)
machine: must succeed: curl -fL http://localhost/
machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
machine #                                  Dload  Upload   Total   Spent    Left  Speed
machine #   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0[   25.434937] postgres[1275]: [1275] ERROR:  relation "objectcache" does not exist at character 69
machine # [   25.439201] postgres[1275]: [1275] STATEMENT:  SELECT /* SqlBagOStuff::fetchBlobs  */  keyname,value,exptime  FROM "objectcache"    WHERE keyname = 'mediawiki:messages:en' AND (exptime >= '2026-01-17 03:26:20+00')
machine # [   25.449953] postgres[1275]: [1275] ERROR:  relation "objectcache" does not exist at character 69
machine # [   25.454892] postgres[1275]: [1275] STATEMENT:  SELECT /* SqlBagOStuff::fetchBlobs  */  keyname,value,exptime  FROM "objectcache"    WHERE keyname = 'mediawiki:messages:en' AND (exptime >= '2026-01-17 03:26:21+00')
machine # [   25.461672] postgres[1275]: [1275] ERROR:  relation "objectcache" does not exist at character 69
machine # [   25.465251] postgres[1275]: [1275] STATEMENT:  SELECT /* SqlBagOStuff::fetchBlobs  */  keyname,value,exptime  FROM "objectcache"    WHERE keyname = 'mediawiki:messages:en:status' AND (exptime >= '2026-01-17 03:26:21+00')
machine # [   25.471780] postgres[1275]: [1275] ERROR:  relation "objectcache" does not exist at character 69
machine # [   25.476625] postgres[1275]: [1275] STATEMENT:  SELECT /* SqlBagOStuff::fetchBlobs  */  keyname,value,exptime  FROM "objectcache"    WHERE keyname = 'mediawiki:messages:en:status' AND (exptime >= '2026-01-17 03:26:21+00')
machine # [   25.508526] postgres[1276]: [1276] ERROR:  relation "page" does not exist at character 78
machine # [   25.513230] postgres[1276]: [1276] STATEMENT:  SELECT /* MessageCache::loadFromDB(en)-big  */  page_title,page_latest  FROM "page"    WHERE page_is_redirect = 0 AND page_namespace = 8 AND (page_title NOT LIKE '%/%' ESCAPE '`') AND (page_len > 10000)
machine #   0     0   0     0   0     0     0     0  --:--:--  0:00:01 --:--:--     0  0     0   0    [   25.739196] postgres[1276]: [1276] ERROR:  relation "updatelog" does not exist at character 77
machine #  0   0   [   25.750295] postgres[1276]: [1276] STATEMENT:  SELECT /* MediaWiki\Installer\Pingback::wasRecentlySent  */  ul_value  FROM "updatelog"    WHERE ul_key = 'Pingback-1.45.0'  LIMIT 1
machine #   0     0     0  --:--:--  0:00:01 --:--:--     0
machine # curl: (22) The requested URL returned error: 500
machine: output: 
!!! Traceback (most recent call last):
!!!   File "<string>", line 5, in <module>
!!!     page = machine.succeed("curl -fL http://localhost/")
!!! 
!!! RequestedAssertionFailed: command `curl -fL http://localhost/` failed (exit code 22)
```
### Additional context

Came across this while reviewing #480468, going by the first Hydra failure date it was likely caused by #469454.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.56-hardened1, NixOS, 26.05 (Yarara), 26.05.20251208.addf7cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/98mad1s6hrryyflb6qf6hd4xyb8r7cy4-source`

### Notify maintainers

Since the module & tests don't have maintainers listed, pinging the package maintainers:
@astro @SuperSandro2000 @tanneberger @gshipunov

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480903
