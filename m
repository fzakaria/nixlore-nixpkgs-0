From: "mateowoetam" <mateowoetam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/immich: does not create or chown mediaLocation when using mounted drive (e.g. /run/media/E)
Date: Thu, 19 Feb 2026 02:27:12 +0000
Message-ID: <491953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491953
X-GitHub-Login: mateowoetam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

If the `services.immich.mediaLocation` is set to a directory on a mounted external drive (for example, `/run/media/E/immich`), the Immich NixOS module will not automatically create the directory or `.immich` files and make it owned by the specified `immich` user and group.

This will cause the service to fail to start.

### Steps to reproduce

1. Add the secondary drive to `configuration.nix`:

 ```nix
   fileSystems = {
     "/run/media/E" = {
       device = "/dev/sda1";
       fsType = "btrfs";
       options = [ "defaults" "nofail" ];
     };
   };
 ```
2. Add Immich configuration with custom `mediaLocation`:

 ```nix
   services.immich = {
     enable = true;
     mediaLocation = "/run/media/E/immich";
     user = "immich";
     group = "immich";
   };
```
3. Add Immich user configuration:
```nix
  users = {
    users = {
      immich = {
        extraGroups = [
          "video"
          "render"
          "immich"
        ];
      };
```
4. Execute the following command:

 ```bash
   sudo nixos-rebuild switch
```
5. Start or restart the Immich services.

6. Immich fails to start.

### Expected behaviour

When `mediaLocation` is set it actually detects the location, creates the directories and the .immich files and runs properly.

### Screenshots

_No response_

### Relevant log output
```console
Feb 18 19:14:46 hermes systemd[1]: immich-server.service: Failed with result 'exit-code'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
lines 1308-1389/1444 97%
Feb 18 19:14:44 hermes immich[48710]:   file: 'postinit.c',
Feb 18 19:14:44 hermes immich[48710]:   line: '501',
Feb 18 19:14:44 hermes immich[48710]:   routine: 'CheckMyDatabase'
Feb 18 19:14:44 hermes immich[48710]: }
Feb 18 19:14:44 hermes immich[48710]: Postgres notice: {
Feb 18 19:14:44 hermes immich[48710]:   severity_local: 'WARNING',
Feb 18 19:14:44 hermes immich[48710]:   severity: 'WARNING',
Feb 18 19:14:44 hermes immich[48710]:   code: '01000',
Feb 18 19:14:44 hermes immich[48710]:   message: 'database "immich" has a collation version mismatch',
Feb 18 19:14:44 hermes immich[48710]:   detail: 'The database was created using collation version 2.40, but the operating system provides version 2.42.',
Feb 18 19:14:44 hermes immich[48710]:   hint: 'Rebuild all objects in this database that use the default collation and run ALTER DATABASE immich REFRESH COLLATION VERSION, or build PostgreSQL with the right library version.',
Feb 18 19:14:44 hermes immich[48710]:   file: 'postinit.c',
Feb 18 19:14:44 hermes immich[48710]:   line: '501',
Feb 18 19:14:44 hermes immich[48710]:   routine: 'CheckMyDatabase'
Feb 18 19:14:44 hermes immich[48710]: }
Feb 18 19:14:45 hermes immich[48710]: Starting api worker
Feb 18 19:14:45 hermes immich[48710]: Starting microservices worker
Feb 18 19:14:46 hermes immich[48710]: (node:48710) ExperimentalWarning: WASI is an experimental feature and might change at any time
Feb 18 19:14:46 hermes immich[48710]: (Use `node --trace-warnings ...` to show where the warning was created)
Feb 18 19:14:46 hermes immich[48710]: [Nest] 48710  - 02/18/2026, 7:14:46 PM     LOG [Microservices:WebsocketRepository] Initialized websocket server
Feb 18 19:14:46 hermes immich[48743]: (node:48743) ExperimentalWarning: WASI is an experimental feature and might change at any time
Feb 18 19:14:46 hermes immich[48743]: (Use `node --trace-warnings ...` to show where the warning was created)
Feb 18 19:14:46 hermes immich[48710]: Postgres notice: {
Feb 18 19:14:46 hermes immich[48710]:   severity_local: 'WARNING',
Feb 18 19:14:46 hermes immich[48710]:   severity: 'WARNING',
Feb 18 19:14:46 hermes immich[48710]:   code: '01000',
Feb 18 19:14:46 hermes immich[48710]:   message: 'database "immich" has a collation version mismatch',
Feb 18 19:14:46 hermes immich[48710]:   detail: 'The database was created using collation version 2.40, but the operating system provides version 2.42.',
Feb 18 19:14:46 hermes immich[48710]:   hint: 'Rebuild all objects in this database that use the default collation and run ALTER DATABASE immich REFRESH COLLATION VERSION, or build PostgreSQL with the right library version.',
Feb 18 19:14:46 hermes immich[48710]:   file: 'postinit.c',
Feb 18 19:14:46 hermes immich[48710]:   line: '501',
Feb 18 19:14:46 hermes immich[48710]:   routine: 'CheckMyDatabase'
Feb 18 19:14:46 hermes immich[48710]: }
Feb 18 19:14:46 hermes immich[48710]: Postgres notice: {
Feb 18 19:14:46 hermes immich[48710]:   severity_local: 'WARNING',
Feb 18 19:14:46 hermes immich[48710]:   severity: 'WARNING',
Feb 18 19:14:46 hermes immich[48710]:   code: '01000',
Feb 18 19:14:46 hermes immich[48710]:   message: 'database "immich" has a collation version mismatch',
Feb 18 19:14:46 hermes immich[48710]:   detail: 'The database was created using collation version 2.40, but the operating system provides version 2.42.',
Feb 18 19:14:46 hermes immich[48710]:   hint: 'Rebuild all objects in this database that use the default collation and run ALTER DATABASE immich REFRESH COLLATION VERSION, or build PostgreSQL with the right library version.',
Feb 18 19:14:46 hermes immich[48710]:   file: 'postinit.c',
Feb 18 19:14:46 hermes immich[48710]:   line: '501',
Feb 18 19:14:46 hermes immich[48710]:   routine: 'CheckMyDatabase'
Feb 18 19:14:46 hermes immich[48710]: }
Feb 18 19:14:46 hermes immich[48710]: [Nest] 48710  - 02/18/2026, 7:14:46 PM     LOG [Microservices:DatabaseRepository] targetLists=1, current=1 for clip_index of 2130 rows
Feb 18 19:14:46 hermes immich[48710]: [Nest] 48710  - 02/18/2026, 7:14:46 PM     LOG [Microservices:DatabaseRepository] targetLists=1, current=1 for face_index of 1213 rows
Feb 18 19:14:46 hermes immich[48710]: [Nest] 48710  - 02/18/2026, 7:14:46 PM     LOG [Microservices:DatabaseRepository] Running migrations
Feb 18 19:14:46 hermes immich[48710]: Postgres notice: {
Feb 18 19:14:46 hermes immich[48710]:   severity_local: 'WARNING',
Feb 18 19:14:46 hermes immich[48710]:   severity: 'WARNING',
Feb 18 19:14:46 hermes immich[48710]:   code: '01000',
Feb 18 19:14:46 hermes immich[48710]:   message: 'database "immich" has a collation version mismatch',
Feb 18 19:14:46 hermes immich[48710]:   detail: 'The database was created using collation version 2.40, but the operating system provides version 2.42.',
Feb 18 19:14:46 hermes immich[48710]:   hint: 'Rebuild all objects in this database that use the default collation and run ALTER DATABASE immich REFRESH COLLATION VERSION, or build PostgreSQL with the right library version.',
Feb 18 19:14:46 hermes immich[48710]:   file: 'postinit.c',
Feb 18 19:14:46 hermes immich[48710]:   line: '501',
Feb 18 19:14:46 hermes immich[48710]:   routine: 'CheckMyDatabase'
Feb 18 19:14:46 hermes immich[48710]: }
Feb 18 19:14:46 hermes immich[48710]: [Nest] 48710  - 02/18/2026, 7:14:46 PM     LOG [Microservices:DatabaseRepository] Finished running migrations
Feb 18 19:14:46 hermes immich[48710]: [Nest] 48710  - 02/18/2026, 7:14:46 PM     LOG [Microservices:StorageService] Verifying system mount folder checks, current state: {"mountChecks":{"thumbs":true,"upload":true,"backups":true,"library":true,"profile":true,"encoded-video":true}}
Feb 18 19:14:46 hermes immich[48710]: [Nest] 48710  - 02/18/2026, 7:14:46 PM   ERROR [Microservices:StorageService] Failed to read (/run/media/E/immich/encoded-video/.immich): Error: EACCES: permission denied, open '/run/media/E/immich/encoded-video/.immich'
Feb 18 19:14:46 hermes immich[48710]: microservices worker error: Error: Failed to read: "<UPLOAD_LOCATION>/encoded-video/.immich (/run/media/E/immich/encoded-video/.immich) - Please see https://docs.immich.app/administration/system-integrity#folder-checks for more information.", stack>
Feb 18 19:14:46 hermes immich[48710]:     at StorageService.verifyReadAccess (/nix/store/y2dz0i2zbr13x0h2bm58g6i8xlxlkvmj-immich-2.5.6/lib/node_modules/immich/dist/services/storage.service.js:129:19)
Feb 18 19:14:46 hermes immich[48710]:     at async /nix/store/y2dz0i2zbr13x0h2bm58g6i8xlxlkvmj-immich-2.5.6/lib/node_modules/immich/dist/services/storage.service.js:56:21
Feb 18 19:14:46 hermes immich[48710]:     at async /nix/store/y2dz0i2zbr13x0h2bm58g6i8xlxlkvmj-immich-2.5.6/lib/node_modules/immich/dist/repositories/database.repository.js:368:27
Feb 18 19:14:46 hermes immich[48710]:     at async /nix/store/y2dz0i2zbr13x0h2bm58g6i8xlxlkvmj-immich-2.5.6/lib/node_modules/immich/node_modules/.pnpm/kysely@0.28.2/node_modules/kysely/dist/cjs/kysely.js:535:20
Feb 18 19:14:46 hermes immich[48710]:     at async DefaultConnectionProvider.provideConnection (/nix/store/y2dz0i2zbr13x0h2bm58g6i8xlxlkvmj-immich-2.5.6/lib/node_modules/immich/node_modules/.pnpm/kysely@0.28.2/node_modules/kysely/dist/cjs/driver/default-connection-provider.js:12:20)
Feb 18 19:14:46 hermes immich[48710]:     at async /nix/store/y2dz0i2zbr13x0h2bm58g6i8xlxlkvmj-immich-2.5.6/lib/node_modules/immich/dist/repositories/database.repository.js:365:13
Feb 18 19:14:46 hermes immich[48710]: microservices worker exited with code 1
Feb 18 19:14:46 hermes immich[48710]: Killing api process
Feb 18 19:14:46 hermes systemd[1]: immich-server.service: Main process exited, code=exited, status=1/FAILURE
```
### Additional context

Manual workaround:

I made the directories manually and the `.immich` file in each:
`upload/, library/, thumbs/, encoded-video/, profile/, backups/`
```
sudo mkdir -p /run/media/E/immich
sudo chown -R immich:immich /run/media/E/immich
sudo chmod +x /run/media/E
```
After these changes, Immich runs normally.

this helped me figure out how to fix it imperatively: https://docs.immich.app/administration/system-integrity/

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.0, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`
```
### Notify maintainers

@dotlambda
@jvanbruegge
@Scrumplex
 @Titaniumtown

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491953
