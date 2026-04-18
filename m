From: "ananthb" <ananthb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] prometheus-rtorrent-exporter: init at 1.7.0
Date: Sat, 18 Apr 2026 06:02:30 +0000
Message-ID: <511086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511086
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Add `prometheus-rtorrent-exporter` package (v1.7.0) — a Prometheus exporter for rTorrent
- Add NixOS module at `services.prometheus.exporters.rtorrent` with options for the rTorrent XML-RPC address, tracker collection, and TLS verification
- Register the exporter in the prometheus exporters list

## Description

[rtorrent-exporter](https://github.com/aauren/rtorrent-exporter) is a Go-based Prometheus exporter that collects metrics from rTorrent via its XML-RPC interface (exposed through a reverse proxy like nginx that translates HTTP to SCGI).

### Usage example

```nix
services.prometheus.exporters.rtorrent = {
  enable = true;
  rtorrentAddr = "http://localhost:8080";
};
```

## Things done

- [x] Built package successfully with `nix-build -A prometheus-rtorrent-exporter`
- [x] Verified NixOS module evaluates correctly
- [x] Added maintainer (`ananthb`)
- [ ] NixOS test for the exporter

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511086
base-commit: 6df0e717090e8de99647233b446819b0967d9f36
