From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.Starman: security issues < 0.4019
Date: Mon, 26 Oct 2026 08:42:01 +0000
Message-ID: <579136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579136
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3187)

## [CVE-2026-115822](https://tracker.security.nixos.org/suggestions/by-id/61013) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115822))

**Starman versions before 0.4019 for Perl allow CPU exhaustion via quadratic regex backtracking when parsing chunked request bodies**
Starman versions before 0.4019 for Perl allow CPU exhaustion via quadratic regex backtracking when parsing chunked request bodies.

Starman decodes chunked request bodies before calling the application, matching each chunk-size line with `s/^(([0-9a-fA-F]+).*\015\012)//`. A line of hex digits followed by a bare LF and then CRLF never matches, because `.` does not match LF, and each failed attempt backtracks in time quadratic in the length of the hex run. Nothing limits the length of the line.

A remote attacker can exhaust worker CPU by sending such requests to any route.

### References

- https://github.com/miyagawa/Starman/commit/0f33f9b132b5e410d6cce722ff71988e22476acf.patch (`patch`)
- https://metacpan.org/release/MIYAGAWA/Starman-0.4019/changes (`release-notes`)

## [CVE-2026-115823](https://tracker.security.nixos.org/suggestions/by-id/61072) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115823))

**Starman versions before 0.4019 for Perl send response bodies for HEAD requests, desynchronizing responses on keep-alive connections**
Starman versions before 0.4019 for Perl send response bodies for HEAD requests, desynchronizing responses on keep-alive connections.

For a HEAD request Starman omits chunked framing but still writes the body returned by the application, on both the array and streaming response paths. Responses with a 1xx, 204 or 304 status also carry the body.

On a keep-alive or pipelined connection the client reads those bytes as the start of the next response. A front-end proxy that reuses upstream connections may then pair responses with the wrong requests.

### References

- https://github.com/miyagawa/Starman/commit/91c47c529cd1e100f938486896ea9083ec3ec7bf.patch (`patch`)
- https://metacpan.org/release/MIYAGAWA/Starman-0.4019/changes (`release-notes`)

## [CVE-2026-115824](https://tracker.security.nixos.org/suggestions/by-id/61077) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115824))

**Starman versions before 0.4019 for Perl allow memory exhaustion via unbounded buffering of chunked request bodies**
Starman versions before 0.4019 for Perl allow memory exhaustion via unbounded buffering of chunked request bodies.

The chunked body decoder keeps each chunk in memory until the whole chunk and its CRLF have arrived, and sets no limit on the length of a chunk-size line. A client that declares a huge chunk size and streams data, or sends a chunk-size line that never ends, grows the buffer for as long as it keeps sending.

A remote attacker can exhaust worker memory with a single connection.

### References

- https://github.com/miyagawa/Starman/commit/d789a02dbe5408ef5f7a4659078d0008dd84c308.patch (`patch`)
- https://github.com/miyagawa/Starman/commit/0f33f9b132b5e410d6cce722ff71988e22476acf.patch (`patch`)
- https://metacpan.org/release/MIYAGAWA/Starman-0.4019/changes (`release-notes`)

## [CVE-2026-115817](https://tracker.security.nixos.org/suggestions/by-id/61063) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115817))

**Starman versions before 0.4019 for Perl allow a stalled request body to hold a worker indefinitely, as read_timeout covers only the headers**
Starman versions before 0.4019 for Perl allow a stalled request body to hold a worker indefinitely, as read_timeout covers only the headers.

Content-Length and chunked request bodies are read with blocking reads and no deadline. A client that sends complete headers and then stalls or trickles the body keeps the worker waiting until it disconnects.

A remote attacker can take every worker with a few such connections, five with the default worker count, so the server stops answering requests.

Version 0.4019 applies read_timeout to each wait for body data and adds a body_timeout limit, 300 seconds by default, on the total time to read a body.

### References

- https://github.com/miyagawa/Starman/commit/89dffd3bdc9baa1cbe1b48a43615586ba2588558.patch (`patch`)
- https://github.com/miyagawa/Starman/commit/a30533c03051502d6b67cd48b3a95a61e129691b.patch (`patch`)
- https://metacpan.org/release/MIYAGAWA/Starman-0.4019/changes (`release-notes`)

## Affected packages

- `perlPackages.Starman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.Starman+in%3Atitle+-%3E+in%3Atitle))
  - 0.4018@master
  - 0.4018@release-26.05
- `perl5Packages.Starman` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.Starman+in%3Atitle+-%3E+in%3Atitle))
  - 0.4018@master
  - 0.4018@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579136
