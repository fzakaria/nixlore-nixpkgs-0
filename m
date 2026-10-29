From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.HTTPBody: security issues < 1.24_01
Date: Thu, 29 Oct 2026 14:20:33 +0000
Message-ID: <580522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580522
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3205)

## [CVE-2026-116132](https://tracker.security.nixos.org/suggestions/by-id/62598) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116132))

**HTTP::Body versions before 1.23_01 for Perl leave the temporary file of an incomplete multipart upload on disk**
HTTP::Body versions before 1.23_01 for Perl leave the temporary file of an incomplete multipart upload on disk.

The multipart parser creates a temporary file as soon as a file part starts, but adds it to the upload list only when the part completes. Uploads are only ever deleted from that list, by the cleanup option or by the caller, so a body that ends inside a file part leaves its temporary file where nothing can find it.

A remote attacker can fill the temporary directory by repeating such requests, leaving one file behind for each.

### References

- https://rt.cpan.org/Public/Bug/Display.html?id=84004 (`issue-tracking`)
- https://github.com/libwww-perl/HTTP-Body/commit/29e933b22ff918ccf5412d3513c885208511cfa3.patch (`patch`)
- https://metacpan.org/release/GETTY/HTTP-Body-1.24/changes (`release-notes`)

## [CVE-2026-116135](https://tracker.security.nixos.org/suggestions/by-id/62643) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116135))

**HTTP::Body versions before 1.23_01 for Perl drop mixed-case percent escapes from urlencoded form fields instead of decoding them**
HTTP::Body versions before 1.23_01 for Perl drop mixed-case percent escapes from urlencoded form fields instead of decoding them.

The decode table holds only the all-lowercase and all-uppercase spelling of each hex pair, while the escape pattern matches either case. An escape such as %aB finds no entry and is replaced with nothing, joining the bytes on either side. Hex digits in percent escapes are case-insensitive, and conforming decoders return the byte.

A remote attacker can send a field name or value that a conforming decoder in front of the application reads differently, so that pass%aBword reaches the application as password.

### References

- https://github.com/libwww-perl/HTTP-Body/commit/336f1a23b4115a5cbeb546f36df5af62c90bdc0d.patch (`patch`)
- https://metacpan.org/release/GETTY/HTTP-Body-1.24/changes (`release-notes`)
- https://www.rfc-editor.org/rfc/rfc3986#section-2.1

## [CVE-2026-116285](https://tracker.security.nixos.org/suggestions/by-id/62993) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116285))

**HTTP::Body versions before 1.23_01 for Perl allow CPU exhaustion via quadratic regex backtracking when parsing chunked request bodies**
HTTP::Body versions before 1.23_01 for Perl allow CPU exhaustion via quadratic regex backtracking when parsing chunked request bodies.

In chunked mode, used when no content length is given, add() matches each chunk-size line with `/^([\da-fA-F]+).*\x0D\x0A/`. On a line of hex digits whose first LF has no CR before it, the digits and `.*` backtrack against each other, so a single add() takes time quadratic in the line's length. Nothing limits how long the line can be.

A remote attacker can exhaust CPU in applications that pass chunked request bodies to HTTP::Body.

### References

- https://github.com/libwww-perl/HTTP-Body/commit/954a5343d2a095b59d357f28759c5388d1169574.patch (`patch`)
- https://metacpan.org/release/GETTY/HTTP-Body-1.24/changes (`release-notes`)

## [CVE-2026-116134](https://tracker.security.nixos.org/suggestions/by-id/63102) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116134))

**HTTP::Body versions before 1.23_01 for Perl allow memory exhaustion via an unbounded multipart part header block**
HTTP::Body versions before 1.23_01 for Perl allow memory exhaustion via an unbounded multipart part header block.

The multipart parser takes everything up to the first blank line after a boundary as the part's header block, with no limit on its size or number of lines. Every line is stored in the part's header hash, so a block of short lines costs about 60 bytes of memory per input byte.

A remote attacker can exhaust worker memory with a single request.

### References

- https://github.com/libwww-perl/HTTP-Body/commit/c5d13911aabfad4a7ae4b6ee98ac2315400e5ed5.patch (`patch`)
- https://metacpan.org/release/GETTY/HTTP-Body-1.24/changes (`release-notes`)

## [CVE-2026-116133](https://tracker.security.nixos.org/suggestions/by-id/63288) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116133))

**HTTP::Body versions before 1.23_01 for Perl allow CPU exhaustion via quadratic rescanning of a multipart body with a missing or malformed boundary**
HTTP::Body versions before 1.23_01 for Perl allow CPU exhaustion via quadratic rescanning of a multipart body with a missing or malformed boundary.

Before the first part, and between parts, the multipart parser searches the whole buffered body for the next boundary. On a miss it keeps everything and searches again from the start when the next chunk arrives. A body with no boundary, or with a delimiter followed by neither CRLF nor "--", is therefore rescanned on every chunk, taking time quadratic in its size.

A remote attacker can exhaust worker CPU with a few such requests.

### References

- https://github.com/libwww-perl/HTTP-Body/commit/bf77eb959bbe1641b77f69eefe98d58ce4c4ec79.patch (`patch`)
- https://metacpan.org/release/GETTY/HTTP-Body-1.24/changes (`release-notes`)

## [CVE-2026-116131](https://tracker.security.nixos.org/suggestions/by-id/62894) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116131))

**HTTP::Body versions before 1.23_01 for Perl allow memory and temporary file exhaustion via an unlimited number of form fields and multipart parts**
HTTP::Body versions before 1.23_01 for Perl allow memory and temporary file exhaustion via an unlimited number of form fields and multipart parts.

The urlencoded parser splits the whole body on its separators at once, creating one scalar per separator before any field is stored. This costs about 90 bytes of memory per separator byte. The multipart parser creates a temporary file for every part that carries a filename. Neither parser limits how many fields or parts a body may hold.

A remote attacker can exhaust worker memory with a body made of separators, or create thousands of temporary files with one request of small file parts.

### References

- https://github.com/libwww-perl/HTTP-Body/commit/47beca524a3062eacfd646664576f005fb4be19b.patch (`patch`)
- https://metacpan.org/release/GETTY/HTTP-Body-1.24/changes (`release-notes`)

## [CVE-2026-117500](https://tracker.security.nixos.org/suggestions/by-id/62647) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-117500))

**HTTP::Body versions before 1.24_01 for Perl allow CPU exhaustion via regex backtracking on the filename of a multipart upload**
HTTP::Body versions before 1.24_01 for Perl allow CPU exhaustion via regex backtracking on the filename of a multipart upload.

For every file part, the multipart parser finds the suffix of the uploaded filename by matching the default $basename_regexp, qr/[^.]+(\.[^\\\/]+)$/, against the whole basename. A basename made of many dots and ending in a backslash makes the regex backtrack in time quadratic in its length.

A remote attacker can exhaust CPU with one request, as a basename of about 32 KB takes several seconds to match and every file part is matched separately.

### References

- https://github.com/libwww-perl/HTTP-Body/commit/9ab46daaede02fb13ea55a7e3ede34c8b918d8ca.patch (`patch`)
- https://github.com/libwww-perl/HTTP-Body/commit/3abc958d78bd84bf4abb87bad79b9432eab7e694.patch (`patch`)
- https://metacpan.org/release/GETTY/HTTP-Body-1.24_01/changes (`release-notes`)

## [CVE-2026-117501](https://tracker.security.nixos.org/suggestions/by-id/62731) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-117501))

**HTTP::Body versions before 1.24_01 for Perl allow memory exhaustion via unbounded buffering of chunked request bodies**
HTTP::Body versions before 1.24_01 for Perl allow memory exhaustion via unbounded buffering of chunked request bodies.

In chunked mode, used when no content length is given, add() holds each chunk in memory until all of it has arrived. A line that is not a chunk-size line, a size line without CRLF, or a size too large to fit an integer leaves the parser waiting forever, and every later add() grows the buffer.

A remote attacker can exhaust memory in applications that pass chunked request bodies to HTTP::Body.

### References

- https://github.com/libwww-perl/HTTP-Body/commit/7c6dc1ecd49e30ac405a3959c606ba389718f556.patch (`patch`)
- https://metacpan.org/release/GETTY/HTTP-Body-1.24_01/changes (`release-notes`)

## Affected packages

- `perlPackages.HTTPBody` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.HTTPBody+in%3Atitle+-%3E+in%3Atitle))
  - 1.23@master
  - 1.23@release-26.05
- `perl5Packages.HTTPBody` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.HTTPBody+in%3Atitle+-%3E+in%3Atitle))
  - 1.23@master
  - 1.23@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580522
