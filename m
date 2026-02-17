From: "evanlhatch" <evanlhatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] beyla: init at 2.8.5
Date: Tue, 17 Feb 2026 23:27:45 +0000
Message-ID: <491544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491544
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description of changes

This PR adds Beyla, an eBPF-based auto-instrumentation tool for OpenTelemetry and Prometheus metrics. Beyla allows for vendor-agnostic application observability without requiring code modifications.

**Key features:**
- Zero-code automatic instrumentation using eBPF
- Support for HTTP/HTTPS/HTTP2 and gRPC
- Generates OpenTelemetry traces and Prometheus metrics
- Works with multiple languages (Go, Java, .NET, Python, Ruby, Rust, etc.)

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] Tested using sandboxing
- [x] Tested basic functionality of all binary files
  - `beyla --help` works
  - Binary runs and shows version info
- [x] Fits CONTRIBUTING.md
- [x] Package name follows naming conventions
- [x] Added myself as maintainer

## Upstream Information

- **Homepage**: https://github.com/grafana/beyla
- **Documentation**: https://grafana.com/docs/beyla/
- **License**: Apache-2.0
- **Platforms**: Linux only (requires eBPF kernel >= 5.8)
- **Latest version**: v2.8.5 (released Jan 13, 2026)

## Build verification

```bash
$ nix-build -A beyla
/nix/store/...-beyla-2.8.5

$ ./result/bin/beyla --help
Usage of ./result/bin/beyla:
  -config string
        path to the configuration file
```

## Additional notes

- Tests are disabled (`doCheck = false`) as they require a kernel with eBPF enabled
- Package requires Linux kernel >= 5.8 with BTF (BPF Type Format) enabled
- Uses CGO for eBPF integration with libbpf
- Fetches git submodules as required by upstream build process

---

**Related projects by Grafana in nixpkgs:**
- `grafana`
- `grafana-agent`
- `grafana-loki`
- `tempo`
- `mimir`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491544
base-commit: 530a41506f2b50da01bcfca8432a456a7dc82d5a
