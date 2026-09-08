From: "jungfred" <jungfred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/paperless: The paperless-exporter.service fails creating a zip file
Date: Tue, 08 Sep 2026 15:52:00 +0000
Message-ID: <561312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561312
X-GitHub-Login: jungfred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The systemd service `paperless-exporter.service` fails to create a backup with following error since I've updated from 3.0.5 to 3.1.3:
```
Sep 08 16:45:03 desktop-pc systemd[1]: Started paperless-exporter.service.
Sep 08 16:45:05 desktop-pc paperless-exporter-start[35860]: CommandError: --compare-checksums and --compare-json have no effect when used with --zip
Sep 08 16:45:06 desktop-pc systemd[1]: paperless-exporter.service: Main process exited, code=exited, status=1/FAILURE
Sep 08 16:45:06 desktop-pc systemd[1]: paperless-exporter.service: Failed with result 'exit-code'.
Sep 08 16:45:06 desktop-pc systemd[1]: paperless-exporter.service: Consumed 2.995s CPU time over 3.036s wall clock time, 140.6M memory peak, 8K read from disk.
Sep 08 16:45:06 desktop-pc systemd[1]: paperless-exporter.service: Triggering OnFailure= dependencies.
```

```
systemctl --failed
  UNIT                       LOAD   ACTIVE SUB    DESCRIPTION               
● paperless-exporter.service loaded failed failed paperless-exporter.service
```


On previous versions the backup worked well and I haven't made any changes to my configuration.
However, the manual backup still works:
```
sudo -u paperless paperless-manage document_exporter /var/lib/paperless/export -d -z
  Exporting documents... ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 1137/1137 0:00:29 0:00:00
```

The exporter is configured with this configuration:
```
      exporter = {
        enable = true;
        directory = "/var/lib/paperless/export/";
        onCalendar = "16:45";
        settings = {
          "delete" = true;
          "zip" = true;
        };
      };
```

For testing I've removed the "zip" from the exporter settings and started the systemd service `paperless-exporter.service` again.
This time it created a backup (without a zip file) and no error appeared in the log:
```
journalctl -u paperless-exporter.service -f
Sep 08 17:12:33 desktop-pc systemd[1]: Started paperless-exporter.service.
Sep 08 17:12:41 desktop-pc systemd[1]: paperless-exporter.service: Deactivated successfully.
Sep 08 17:12:41 desktop-pc systemd[1]: paperless-exporter.service: Consumed 6.741s CPU time over 7.326s wall clock time, 1.5G memory peak, 159.5M read from disk, 993.2M written to disk.
Sep 08 17:12:41 desktop-pc systemd[1]: paperless-exporter.service: Triggering OnSuccess= dependencies.
```

So the workaround seems to create the backups not as a zip file.

### Steps to reproduce

- configure paperless with
```
services.paperless.exporter.settings = { 
"zip" = true;
};
```

- rebuild and start `paperless-exporter.service`

### Expected behaviour

Run `paperless-exporter.service` and create backup as zip-file.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.3, NixOS, 26.11 (Zokor), 26.11pre1068089.c043004d1c69`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/6w38m3ihj95a2m5lhizdh79yp5gl1n55-nixos/nixos`


### Notify maintainers

@leona-ya @SuperSandro2000 @erikarvstedt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/561312
