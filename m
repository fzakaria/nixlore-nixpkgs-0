From: "KaspervanM" <KaspervanM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fosrl-pangolin: No write permissions in the `.next` dir
Date: Sat, 04 Jul 2026 11:26:33 +0000
Message-ID: <538346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538346
X-GitHub-Login: KaspervanM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When creating the admin account during the initial setup of Pangolin, the service logs an error, stating that it does not have the permission to create the `/var/lib/pangolin/.next/cache` directory.

The same error is then shown each time a new connection is made to the service by connecting to the web-page.

After restarting the service, more errors are shown. These are caused by lack of permissions for `rm` to remove files in the `.next` directory.

These errors do not crash the service nor do they seem to hinder functionality as far as I could see.

### Steps to reproduce

1. Enable the Pangolin service as per the [wiki](https://wiki.nixos.org/wiki/User:Jackrosenberg/Pangolin).
2. Navigate to `https://<your-dashboard-domain>/auth/initial-setup` as per the [quick install guide](https://docs.pangolin.net/self-host/quick-install#:~:text=Access%20the%20dashboard).
3. Create the admin account.
4. Check the logs: `journalctl -u pangolin.service | tail -20` to see the errors related to `mkdir`.
5. Restart the Pangolin servide: `sudo systemctl restart pangolin.service`.
6. Check the logs:  `journalctl -u pangolin.service | tail -800` to see the errors related to `rm`.

### Expected behaviour

No logs stating Unhandled Rejection error because of `EACCES: permission denied, mkdir '/var/lib/pangolin/.next/cache'`.

And no logs stating Permission denied for attempting to remove files in the `.next` dirictory after restarting the Pangolin service.

### Screenshots

_No response_

### Relevant log output
```console
jul 04 12:36:04 edge-server pangolin[2679]: 2026-07-04T10:36:04+02:00 [error]: Unhandled Rejection: {"reason":{"errno":-13,"code":"EACCES","syscall":"mkdir","path":"/var/lib/pangolin/.next/cache"}}
jul 04 12:36:04 edge-server pangolin[2679]: [Error: EACCES: permission denied, mkdir '/var/lib/pangolin/.next/cache'] {
jul 04 12:36:04 edge-server pangolin[2679]:   errno: -13,
jul 04 12:36:04 edge-server pangolin[2679]:   code: 'EACCES',
jul 04 12:36:04 edge-server pangolin[2679]:   syscall: 'mkdir',
jul 04 12:36:04 edge-server pangolin[2679]:   path: '/var/lib/pangolin/.next/cache'
jul 04 12:36:04 edge-server pangolin[2679]: }
jul 04 12:36:04 edge-server pangolin[2679]:  ⨯ unhandledRejection:  [Error: EACCES: permission denied, mkdir '/var/lib/pangolin/.next/cache'] {
jul 04 12:36:04 edge-server pangolin[2679]:   errno: -13,
jul 04 12:36:04 edge-server pangolin[2679]:   code: 'EACCES',
jul 04 12:36:04 edge-server pangolin[2679]:   syscall: 'mkdir',
jul 04 12:36:04 edge-server pangolin[2679]:   path: '/var/lib/pangolin/.next/cache'
jul 04 12:36:04 edge-server pangolin[2679]: }
jul 04 12:36:05 edge-server pangolin[2679]:  ⨯ Failed to write image to cache SzPMawSSUFIy0i7LKPNRYPiGOfbDGZ_eRy0dwU6HCuk [Error: EACCES: permission denied, mkdir '/var/lib/pangolin/.next/cache'] {
jul 04 12:36:05 edge-server pangolin[2679]:   errno: -13,
jul 04 12:36:05 edge-server pangolin[2679]:   code: 'EACCES',
jul 04 12:36:05 edge-server pangolin[2679]:   syscall: 'mkdir',
jul 04 12:36:05 edge-server pangolin[2679]:   path: '/var/lib/pangolin/.next/cache'
jul 04 12:36:05 edge-server pangolin[2679]: }
jul 04 13:07:20 edge-server pangolin[3112]: 2026-07-04T11:07:20+02:00 [info]: Ping accumulator stopped
jul 04 13:07:20 edge-server pangolin[3112]: 2026-07-04T11:07:20+02:00 [info]: WebSocket cleanup completed
jul 04 13:07:20 edge-server systemd[1]: Stopping Pangolin reverse proxy tunneling service...
jul 04 13:07:20 edge-server systemd[1]: pangolin.service: Deactivated successfully.
jul 04 13:07:20 edge-server systemd[1]: Stopped Pangolin reverse proxy tunneling service.
jul 04 13:07:20 edge-server systemd[1]: pangolin.service: Consumed 39.125s CPU time over 4min 53.319s wall clock time, 380.6M memory peak, 12K read from disk, 304K written to disk, 90.9K incoming IP traffic, 226.2K outgoing IP traffic.
jul 04 13:07:20 edge-server systemd[1]: Starting Pangolin reverse proxy tunneling service...
jul 04 13:07:20 edge-server systemd[1]: Started Pangolin reverse proxy tunneling service.
jul 04 13:07:20 edge-server pangolin[3194]: rm: cannot remove '.next/BUILD_ID': Permission denied
jul 04 13:07:20 edge-server pangolin[3194]: rm: cannot remove '.next/app-build-manifest.json': Permission denied
jul 04 13:07:20 edge-server pangolin[3194]: rm: cannot remove '.next/app-path-routes-manifest.json': Permission denied
jul 04 13:07:20 edge-server pangolin[3194]: rm: cannot remove '.next/build-manifest.json': Permission denied
jul 04 13:07:20 edge-server pangolin[3194]: rm: cannot remove '.next/package.json': Permission denied
jul 04 13:07:20 edge-server pangolin[3194]: rm: cannot remove '.next/prerender-manifest.json': Permission denied
jul 04 13:07:20 edge-server pangolin[3194]: rm: cannot remove '.next/react-loadable-manifest.json': Permission denied
jul 04 13:07:20 edge-server pangolin[3194]: rm: cannot remove '.next/required-server-files.json': Permission denied
jul 04 13:07:20 edge-server pangolin[3194]: rm: cannot remove '.next/routes-manifest.json': Permission denied
...
jul 04 13:07:20 edge-server pangolin[3194]: rm: cannot remove '.next/static/css/52e6e2929b7dce2e.css': Permission denied
jul 04 13:07:20 edge-server pangolin[3194]: rm: cannot remove '.next/static/css/6635be70d1fb9bb6.css': Permission denied
jul 04 13:07:20 edge-server pangolin[3194]: rm: cannot remove '.next/static/media/650f71698efc5818-s.p.woff2': Permission denied
jul 04 13:07:20 edge-server pangolin[3194]: rm: cannot remove '.next/static/media/7efd853bfdf93d1f-s.p.woff2': Permission denied
jul 04 13:07:20 edge-server pangolin[3194]: rm: cannot remove '.next/static/media/9cb71969f7c59701-s.p.woff2': Permission denied
jul 04 13:07:20 edge-server pangolin[3194]: rm: cannot remove '.next/static/media/d15d536c19d35426-s.p.woff2': Permission denied
jul 04 13:07:21 edge-server pangolin[3208]: Starting migrations from version 1.18.4
jul 04 13:07:21 edge-server pangolin[3208]: Migrations to run:
jul 04 13:07:21 edge-server pangolin[3208]: All migrations completed successfully
```
### Additional context

I checked the permissions in the `.next` directory and saw that the directory and its contents do not have write permission. I figured that this may be the cause of the errors.
```
$ sudo ls -la /var/lib/pangolin/.next/
total 196
dr-xr-xr-x 1 pangolin fossorial    400  4 jul 12:31 .
drwxrwx--- 1 pangolin fossorial     58  4 jul 13:07 ..
-r--r--r-- 1 pangolin fossorial 128794  4 jul 12:31 app-build-manifest.json
-r--r--r-- 1 pangolin fossorial   8120  4 jul 12:31 app-path-routes-manifest.json
-r--r--r-- 1 pangolin fossorial     21  4 jul 12:31 BUILD_ID
-r--r--r-- 1 pangolin fossorial    996  4 jul 12:31 build-manifest.json
-r--r--r-- 1 pangolin fossorial     20  4 jul 12:31 package.json
-r--r--r-- 1 pangolin fossorial   1201  4 jul 12:31 prerender-manifest.json
-r--r--r-- 1 pangolin fossorial    615  4 jul 12:31 react-loadable-manifest.json
-r--r--r-- 1 pangolin fossorial   8962  4 jul 12:31 required-server-files.json
-r--r--r-- 1 pangolin fossorial  28643  4 jul 12:31 routes-manifest.json
dr-xr-xr-x 1 pangolin fossorial    642  4 jul 12:31 server
dr-xr-xr-x 1 pangolin fossorial     70  4 jul 12:31 static
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.05 (Yarara), 26.05.20260630.95ca1e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/p6kclz9j34mx1y1mwnkb1kc563f2n755-source`

### Notify maintainers

@jackrosenberg
@water-sucks

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/538346
