From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/frr: frr daemon doesn't use the frr user
Date: Mon, 08 Sep 2025 23:03:14 +0000
Message-ID: <441325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441325
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I'm trying to use `services.frr` along with `services.prometheus.exporters.frr` but noticed that the frr systemd service doesn't use the frr user just creates it 

This causes the following error

```
Sep 08 22:38:12 fw1 systemd[1]: prometheus-frr-exporter.service: Main process exited, code=exited, status=216/GROUP Sep 08 22:38:12 fw1 systemd[1]: prometheus-frr-exporter.service: Failed with result 'exit-code'.
```

Without overriding user/group in `services.prometheus.exporters.frr` to root

It is worth noting even setting the exporter as root I still see

```
Sep 08 22:55:43 fw1 frr_exporter[27653]: time=2025-09-08T22:55:43.508Z level=ERROR source=collector.go:124 msg="collector scrape failed" name=bgp duration_seconds=0.000154412 err="dial unix /var/run/frr/bgpd.vty: connect: permission denied"
Sep 08 22:56:05 fw1 systemd[1]: Stopping prometheus-frr-exporter.service...
Sep 08 22:56:05 fw1 systemd[1]: prometheus-frr-exporter.service: Deactivated successfully.
Sep 08 22:56:05 fw1 systemd[1]: Stopped prometheus-frr-exporter.service.
Sep 08 22:56:05 fw1 systemd[1]: prometheus-frr-exporter.service: Consumed 90ms CPU time, 4.8M memory peak, 1.7K incoming IP traffic, 39.7K outgoing IP traffic.
Sep 08 22:56:05 fw1 systemd[1]: Started prometheus-frr-exporter.service.
Sep 08 22:56:05 fw1 frr_exporter[28187]: time=2025-09-08T22:56:05.499Z level=INFO source=frr_exporter.go:39 msg="Starting frr_exporter" version="(version=1.8.1, branch=unknown, revision=v1.8.1)"
Sep 08 22:56:05 fw1 frr_exporter[28187]: time=2025-09-08T22:56:05.499Z level=INFO source=frr_exporter.go:40 msg="Build context" build_context="(go=go1.24.6, platform=linux/amd64, user=, date=, tags=unknown)"
Sep 08 22:56:05 fw1 frr_exporter[28187]: time=2025-09-08T22:56:05.499Z level=INFO source=tls_config.go:347 msg="Listening on" address=127.0.0.1:9342
Sep 08 22:56:05 fw1 frr_exporter[28187]: time=2025-09-08T22:56:05.500Z level=INFO source=tls_config.go:350 msg="TLS is disabled." http2=false address=127.0.0.1:9342
Sep 08 22:56:13 fw1 frr_exporter[28187]: time=2025-09-08T22:56:13.509Z level=ERROR source=collector.go:124 msg="collector scrape failed" name=bgp duration_seconds=0.000198086 err="dial unix /var/run/frr/bgpd.vty: connect: permission denied"
Sep 08 22:56:13 fw1 frr_exporter[28187]: time=2025-09-08T22:56:13.509Z level=ERROR source=collector.go:124 msg="collector scrape failed" name=ospf duration_seconds=0.000151255 err="dial unix /var/run/frr/ospfd.vty: connect: no such file or directory"
Sep 08 22:56:13 fw1 frr_exporter[28187]: time=2025-09-08T22:56:13.509Z level=ERROR source=collector.go:124 msg="collector scrape failed" name=bfd duration_seconds=0.0003164 err="dial unix /var/run/frr/bfdd.vty: connect: no such file or directory"
Sep 08 22:56:13 fw1 frr_exporter[28187]: time=2025-09-08T22:56:13.509Z level=ERROR source=collector.go:124 msg="collector scrape failed" name=route duration_seconds=0.000203101 err="dial unix /var/run/frr/zebra.vty: connect: permission denied"
```

So there likely is still an issue. It seems setting user/group `frr` works best



### Steps to reproduce

```
4ra828ddg7lnrxka-prometheus-frr-exporter-1.8.1/bin/frr_exporter: No such process Sep 08 22:38:07 fw1 systemd[1]: prometheus-frr-exporter.service: Main process exited, code=exited, status=216/GROUP Sep 08 22:38:07 fw1 systemd[1]: prometheus-frr-exporter.service: Failed with result 'exit-code'. qSep 08 22:38:12 fw1 systemd[1]: prometheus-frr-exporter.service: Scheduled restart job, restart counter is at 22. Sep 08 22:38:12 fw1 systemd[1]: Started prometheus-frr-exporter.service. Sep 08 22:38:12 fw1 (exporter)[24087]: prometheus-frr-exporter.service: Failed to determine group credentials: No such process Sep 08 22:38:12 fw1 (exporter)[24087]: prometheus-frr-exporter.service: Failed at step GROUP spawning /nix/store/x48y4sllx3x6jk2k4ra828ddg7lnrxka-prometheus-frr-exporter-1.8.1/bin/frr_exporter: No such process Sep 08 22:38:12 fw1 systemd[1]: prometheus-frr-exporter.service: Main process exited, code=exited, status=216/GROUP Sep 08 22:38:12 fw1 systemd[1]: prometheus-frr-exporter.service: Failed with result 'exit-code'. ^C⏎ anthony in ~ 🌐 fw1.scr1.rabbito.tech took 38s ❯ /nix/store/x48y4sllx3x6jk2k4ra828ddg7lnrxka-prometheus-frr-exporter-1.8.1/bin/frr_exporter time=2025-09-08T22:38:15.535Z level=INFO source=frr_exporter.go:39 msg="Starting frr_exporter" version="(version=1.8.1, branch=unknown, revision=v1.8.1)" time=2025-09-08T22:38:15.535Z level=INFO source=frr_exporter.go:40 msg="Build context" build_context="(go=go1.24.6, platform=linux/amd64, user=, date=, tags=unknown)" time=2025-09-08T22:38:15.536Z level=INFO source=tls_config.go:347 msg="Listening on" address=[::]:9342 time=2025-09-08T22:38:15.536Z level=INFO source=tls_config.go:350 msg="TLS is disabled." http2=false address=[::]:9342 ^C⏎ anthony in ~ 🌐 fw1.scr1.rabbito.tech took 3s ❯ systemctl cat frr.service # /etc/systemd/system/frr.service [Unit] After=network-pre.target systemd-sysctl.service Before=network.target Description=FRRouting Documentation=https://frrouting.readthedocs.io/en/latest/setup.html StartLimitBurst=3 StartLimitIntervalSec=180 Wants=network.target X-Restart-Triggers=/nix/store/lp3r25bqrgzv9w99ybr8prl7rv15j6jd-X-Restart-Triggers-frr [Service] Environment="LOCALE_ARCHIVE=/nix/store/a0dh7wvg427f609a5n1wcd95rirvnamv-glibc-locales-2.40-66/lib/locale/locale-archive" Environment="PATH=/nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin:/nix/store/bn3p3g6lsl0wa4ybrvik5rk4j5h3q7lb-find> Environment="TZDIR=/nix/store/mknxn79qjdcn3mw3vbpimqqhiqyyksgm-tzdata-2025b/share/zoneinfo" X-ReloadIfChanged=true ExecReload=/nix/store/4bp1vk3qiv29r6nb8sja7c5f8k1y8gm2-frr-10.4.1/libexec/frr/frrinit.sh reload ExecStart=/nix/store/4bp1vk3qiv29r6nb8sja7c5f8k1y8gm2-frr-10.4.1/libexec/frr/frrinit.sh start ExecStop=/nix/store/4bp1vk3qiv29r6nb8sja7c5f8k1y8gm2-frr-10.4.1/libexec/frr/frrinit.sh stop LimitNOFILE=1024 Nice=-5 NotifyAccess=all PIDFile=/run/frr/watchfrr.pid Restart=always RestartSec=5 TimeoutSec=120 Type=forking WatchdogSec=60 [Install] WantedBy=multi-user.target anthony in ~ 🌐 fw1.scr1.rabbito.tech ❯ systemctl cat prometheus-frr-exporter.service # /etc/systemd/system/prometheus-frr-exporter.service [Unit] After=network.target frr.service Wants=frr.service [Service] Environment="LOCALE_ARCHIVE=/nix/store/a0dh7wvg427f609a5n1wcd95rirvnamv-glibc-locales-2.40-66/lib/locale/locale-archive" Environment="PATH=/nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin:/nix/store/bn3p3g6lsl0wa4ybrvik5rk4j5h3q7lb-find> Environment="TZDIR=/nix/store/mknxn79qjdcn3mw3vbpimqqhiqyyksgm-tzdata-2025b/share/zoneinfo" CapabilityBoundingSet= DeviceAllow= DynamicUser=false ExecStart=/nix/store/x48y4sllx3x6jk2k4ra828ddg7lnrxka-prometheus-frr-exporter-1.8.1/bin/frr_exporter \ \ \ --web.listen-address 127.0.0.1:9342 Group=frrtty LockPersonality=true MemoryDenyWriteExecute=true NoNewPrivileges=true PrivateDevices=true PrivateTmp=true ProtectClock=true ProtectControlGroups=true ProtectHome=true ProtectHostname=true ProtectKernelLogs=true ProtectKernelModules=true ProtectKernelTunables=true ProtectSystem=strict RemoveIPC=true Restart=always
```

### Expected behaviour

The frr daemon likely needs to run as the frr user

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source`
```

### Notify maintainers

@felbinger 

@woffs


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441325
