From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.Starlet: security issues < 0.33
Date: Sat, 31 Oct 2026 10:53:10 +0000
Message-ID: <581339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581339
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3262)

## [CVE-2026-115865](https://tracker.security.nixos.org/suggestions/by-id/63998) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115865))

**Starlet versions before 0.33 for Perl allow a request declaring a large Content-Length to kill a worker by exhausting memory**
Starlet versions before 0.33 for Perl allow a request declaring a large Content-Length to kill a worker by exhausting memory.

The request body is read in a loop that asks sysread for all of the remaining declared length at once. Perl grows the read buffer to that size before any data arrives, so a length larger than available memory makes the worker exit with an uncatchable out of memory error before the application is called.

A remote attacker can force a worker restart with each request of a few bytes.

### References

- https://github.com/kazuho/Starlet/commit/598947ac620fd31b390335c683d79fa244770782.patch (`patch`)
- https://metacpan.org/release/KAZUHO/Starlet-0.33/changes (`release-notes`)

## [CVE-2026-116128](https://tracker.security.nixos.org/suggestions/by-id/64461) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116128))

**Starlet versions from 0.20 before 0.33 for Perl allow memory exhaustion via unbounded buffering when decoding chunked request bodies**
Starlet versions from 0.20 before 0.33 for Perl allow memory exhaustion via unbounded buffering when decoding chunked request bodies.

The decoder adds each read to one buffer of unconsumed input. Nothing limits the length of a chunk-size line, so a line without a CRLF grows the buffer for as long as the client keeps sending, and the read timeout restarts after every read. The data of a large chunk is also held in the buffer until the whole chunk has arrived.

A remote attacker can exhaust a worker's memory with a single request.

### References

- https://github.com/kazuho/Starlet/commit/f3472712fff64329a43d86368768d80b61714106.patch (`patch`)
- https://metacpan.org/release/KAZUHO/Starlet-0.33/changes (`release-notes`)

## [CVE-2026-116127](https://tracker.security.nixos.org/suggestions/by-id/64017) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116127))

**Starlet versions before 0.33 for Perl send a body in responses to HEAD requests, corrupting the next response on a persistent or pipelined connection**
Starlet versions before 0.33 for Perl send a body in responses to HEAD requests, corrupting the next response on a persistent or pipelined connection.

The request method is not passed to the response writer, so whatever body the application returns for a HEAD request is sent. With Plack::Middleware::Head the body is empty, but an HTTP/1.1 response without a Content-Length header still gets the chunked encoding terminator. Responses with status 204 or 304 are also sent with their body.

Pipelined GET and HEAD requests keep the connection open even when keep-alive is disabled, which is the default. A client or proxy reading the connection takes the extra bytes as the start of the next response, which may desynchronize a proxy that shares the connection across clients.

### References

- https://github.com/kazuho/Starlet/commit/859e0c9572cdbed4bb45706d3957b3c025dc0ede.patch (`patch`)
- https://metacpan.org/release/KAZUHO/Starlet-0.33/changes (`release-notes`)

## [CVE-2026-115866](https://tracker.security.nixos.org/suggestions/by-id/64374) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115866))

**Starlet versions from 0.20 before 0.33 for Perl allow CPU exhaustion via regular expression backtracking when decoding chunked request bodies**
Starlet versions from 0.20 before 0.33 for Perl allow CPU exhaustion via regular expression backtracking when decoding chunked request bodies.

A chunk-size line is matched as a run of hex digits, then .* and a CRLF. A run followed by a bare LF and then a CRLF can never match, and the engine retries the match once for each digit, so the time taken grows with the square of the run length. Nothing limits the length of the run, which can span several reads.

A remote attacker can occupy a worker for about a minute of CPU time with one 128 KiB request, before the application is called.

### References

- https://github.com/kazuho/Starlet/commit/229ea56b3b50028e2a644156317e8d0e7cf68a1f.patch (`patch`)
- https://metacpan.org/release/KAZUHO/Starlet-0.33/changes (`release-notes`)

## Affected packages

- `perlPackages.Starlet` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.Starlet+in%3Atitle+-%3E+in%3Atitle))
  - 0.32@master
  - 0.32@release-26.05
- `perl5Packages.Starlet` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.Starlet+in%3Atitle+-%3E+in%3Atitle))
  - 0.32@master
  - 0.32@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581339
