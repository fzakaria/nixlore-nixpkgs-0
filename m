From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rclone: 1.76.0 -> 1.76.1; python3Packages.rclone-python: 0.1.23 -> 0.1.25
Date: Thu, 10 Dec 2026 12:40:40 +0000
Message-ID: <600049.c7586344287@nixpkgs.nixlore.dev>
In-Reply-To: <600049@nixpkgs.nixlore.dev>
References: <600049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600049#issuecomment-7586344287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * related to go

All of those are not applicable to us through rclone, as this requires the go upgrade in nixpkgs.

```
Fix multiple CVEs by upgrading to go1.27.5 (Nick Craig-Wood)

    CVE-2026-97053: net/http: HTTPS proxy HTTP/2 connection pooled under target authority
    CVE-2026-97044: net/http: excessive CPU consumption in IDNA processing
    CVE-2026-97050: encoding/json: excessive memory consumption from unused JSON errors in decoding
    CVE-2026-97049: mime/multipart: small field names can pin large Content-Disposition headers in memory
    CVE-2026-97048: net/http, net/http/httputil, mime/multipart: excessive allocations in media type parsing
    CVE-2026-97047: net/http/httputil: excessive CPU usage in ReverseProxy when forwarding many trailers

Fix multiple CVEs by upgrading to go1.27.4 (Nick Craig-Wood)

    CVE-2026-97054: net/http: HTTP/1 server crash due to MaxBytesReader header race
    CVE-2026-97033: cmd/go: unexpected code execution via --sysroot, -target, -isysroot, -Wl,-syslibroot, and -x cgo flags
    CVE-2026-97034: cmd/go: arbitrary command execution via GCC spec files in cgo linker search directories
    CVE-2026-97035: cmd/go: unexpected code execution and arbitrary file write via Clang -gen-* and GCC -gnat* flags in cgo
    CVE-2026-97036: cmd/go: arbitrary code execution during build on darwin via "-l to_library" in cgo
    CVE-2026-97037: cmd/go: linker script injection via split -Wl, flags and Darwin or symbol linker flags in cgo
    CVE-2026-97038: cmd/go: arbitrary code execution via crafted .syso files and cgo linker input files
    CVE-2026-97039: cmd/go: flag sanitization bypass via "#cgo pkg-config:" directives
    CVE-2026-97040: cmd/go, cmd/link: cgo directive injection via .syso files disguised as Go object files
    CVE-2026-97041: cmd/compile, cmd/link: host linker flag injection via //go:cgo_* directives
    CVE-2026-97042: cmd/cgo, cmd/compile, cmd/link: linker flag injection via cgo_import_dynamic and PE DLL names
    CVE-2026-97043: cmd/go, cmd/compile: unexpected code execution via escaped quotes in //go:cgo_ldflag
```

We only care about:

```
Update github.com/pkg/sftp to v1.13.13 to fix GHSA-2cq8-f6vp-3rjq (Soheil Fakour)
Update github.com/willscott/go-nfs to v0.1.0 to fix a denial of service in serve nfs GHSA-j2j9-wf64-fw9p (Nick Craig-Wood)
Update go.opentelemetry.io/otel/trace to v1.47.0 to fix a security advisory (dependabot[bot])
```
