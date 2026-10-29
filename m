From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.MIMETools: security issue < 5.521
Date: Thu, 29 Oct 2026 14:21:31 +0000
Message-ID: <580525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580525
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3208)

## [CVE-2026-116267](https://tracker.security.nixos.org/suggestions/by-id/62707) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116267))

**MIME::Parser versions before 5.521 for Perl allow memory exhaustion via indented error messages from a truncated, deeply nested message**
MIME::Parser versions before 5.521 for Perl allow memory exhaustion via indented error messages from a truncated, deeply nested message.

Each stored parser diagnostic is indented by three spaces per nesting level. When a message nested N levels deep ends without its closing boundaries, every level logs an error at its own depth, so the stored diagnostics grow with the square of N. The defaults place no limit on nesting depth.

### References

- https://metacpan.org/release/DSKOLL/MIME-tools-5.521/changes (`release-notes`)

## [CVE-2026-116272](https://tracker.security.nixos.org/suggestions/by-id/62723) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116272))

**MIME::Field::ParamVal versions before 5.521 for Perl do not flag a duplicate boundary parameter whose name contains a nested comment**
MIME::Field::ParamVal versions before 5.521 for Perl do not flag a duplicate boundary parameter whose name contains a nested comment.

A parameter written boundary((c))="A" or boundary(\))="A" is stored under that literal name rather than as boundary. A second boundary parameter is then not reported as a duplicate, and MIME::Parser splits the message on it.

Readers that skip comments as RFC 5322 allows take the first boundary instead. A remote sender can hide an attachment from a filter that relies on ambiguous_content() while the recipient's mail client shows it.

### References

- https://metacpan.org/release/DSKOLL/MIME-tools-5.521/changes (`release-notes`)

## [CVE-2026-116264](https://tracker.security.nixos.org/suggestions/by-id/62943) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116264))

**MIME::Field::ParamVal versions before 5.521 for Perl allow one invalid Content-Type parameter to hide the parameters after it, including the multipart boundary**
MIME::Field::ParamVal versions before 5.521 for Perl allow one invalid Content-Type parameter to hide the parameters after it, including the multipart boundary.

Parameter parsing stops at the first parameter whose name it cannot read, such as x:y=1 or a name containing an 8-bit byte, and drops every parameter after it. When the boundary is among them, MIME::Parser keeps the multipart body as a single undecoded part without marking the parse as ambiguous.

Mail readers that skip the invalid parameter still find the boundary. A remote sender can hide an attachment from a filter that relies on ambiguous_content() while the recipient's mail client shows it.

### References

- https://metacpan.org/release/DSKOLL/MIME-tools-5.521/changes (`release-notes`)

## [CVE-2026-116266](https://tracker.security.nixos.org/suggestions/by-id/62945) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116266))

**MIME::Head versions from 5.518 before 5.521 for Perl decode a partly encoded multipart boundary without flagging the parse as ambiguous**
MIME::Head versions from 5.518 before 5.521 for Perl decode a partly encoded multipart boundary without flagging the parse as ambiguous.

The multipart_boundary() method decodes RFC 2047 encoded words anywhere in the boundary, but the ambiguity check only fires when the whole value is one encoded word. A boundary such as abc=?us-ascii?Q?def?= is used as abcdef, and ambiguous_content() returns false.

Encoded words are not allowed in parameters, so other mail readers split the message on the literal value. A remote sender can hide an attachment from a filter that relies on ambiguous_content() while the recipient's mail client shows it.

### References

- https://metacpan.org/release/DSKOLL/MIME-tools-5.521/changes (`release-notes`)

## [CVE-2026-116269](https://tracker.security.nixos.org/suggestions/by-id/63082) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116269))

**MIME::Field::ParamVal versions before 5.521 for Perl turn an RFC 2231 filename with a hyphenated language tag into an empty recommended filename**
MIME::Field::ParamVal versions before 5.521 for Perl turn an RFC 2231 filename with a hyphenated language tag into an empty recommended filename.

A parameter such as filename*=utf-8'en-US'payload.exe is converted to an encoded word with the language tag appended to the charset. The decoder strips the language suffix only when it is a single word, so it cannot resolve the charset UTF-8*EN-US and returns an empty string. The recommended_filename() method returns that empty string rather than falling back to the name parameter.

Other mail readers return payload.exe. A remote sender can get an attachment past a policy that checks file extensions on the recommended filename.

### References

- https://metacpan.org/release/DSKOLL/MIME-tools-5.521/changes (`release-notes`)

## [CVE-2026-116271](https://tracker.security.nixos.org/suggestions/by-id/63092) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116271))

**MIME::Parser::FileUnder versions before 5.521 for Perl reuse a pre-created output directory and follow symlinks in it, letting local users redirect attachment writes**
MIME::Parser::FileUnder versions before 5.521 for Perl reuse a pre-created output directory and follow symlinks in it, letting local users redirect attachment writes.

Each message is written to a directory named msg-<time>-<pid>-<n> under the output base, and an existing directory of that name is used as is. A file name counts as unused when nothing exists at that path, which holds for a dangling symlink, and the body file is then opened in a way that follows the link.

When the output base is writable by other users, as with output_under("/tmp"), a local user can pre-create the directory with a symlink named like an attachment. The parser then writes the attachment to the link target with the privileges of the parsing process.

### References

- https://metacpan.org/release/DSKOLL/MIME-tools-5.521/changes (`release-notes`)

## [CVE-2026-116268](https://tracker.security.nixos.org/suggestions/by-id/63359) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116268))

**MIME::Field::ParamVal versions before 5.521 for Perl allow CPU exhaustion via unclosed comments in header parameters**
MIME::Field::ParamVal versions before 5.521 for Perl allow CPU exhaustion via unclosed comments in header parameters.

The comment pattern used to parse Content-Type and Content-Disposition parameters scans from each "(" to the next ")". In a field with no ")", every "(" scans to the end of the header and fails, so parsing takes time quadratic in the header length. The field is parsed again on each attribute lookup, several times per MIME entity.

A 40 KB header takes about 7 seconds to parse once.

### References

- https://metacpan.org/release/DSKOLL/MIME-tools-5.521/changes (`release-notes`)

## [CVE-2026-116270](https://tracker.security.nixos.org/suggestions/by-id/63083) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116270))

**MIME::Words versions before 5.521 for Perl allow memory exhaustion via repeated "=?" sequences in decode_mimewords**
MIME::Words versions before 5.521 for Perl allow memory exhaustion via repeated "=?" sequences in decode_mimewords.

For each "=?" that does not start a complete encoded word, decode_mimewords appends an error message containing the whole input string to $@. A boundary of 8,000 "=?" pairs (16,000 bytes) adds 8,000 copies of itself to $@, about 128 MB.

From version 5.518, MIME::Parser decodes every multipart boundary this way, so a remote sender can exhaust the memory of the parsing process with one Content-Type header.

### References

- https://metacpan.org/release/DSKOLL/MIME-tools-5.521/changes (`release-notes`)

## [CVE-2026-116265](https://tracker.security.nixos.org/suggestions/by-id/63347) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116265))

**MIME::Field::ParamVal versions before 5.521 for Perl do not flag an ambiguous multipart boundary written as RFC 2231 continuations**
MIME::Field::ParamVal versions before 5.521 for Perl do not flag an ambiguous multipart boundary written as RFC 2231 continuations.

The boundary ambiguity checks look only at a plain boundary= parameter, and a boundary split into RFC 2231 sections (boundary*0=, boundary*1= and so on) is joined after they have run. A repeated section number is concatenated rather than reported as a duplicate. From version 5.518, an encoded word or trailing whitespace in such a boundary also goes unflagged, although multipart_boundary() decodes or strips it.

A remote sender can make MIME::Parser split a message on a different boundary than other mail readers, hiding an attachment from a filter that relies on ambiguous_content() while the recipient's mail client shows it.

### References

- https://metacpan.org/release/DSKOLL/MIME-tools-5.521/changes (`release-notes`)

## [CVE-2026-116273](https://tracker.security.nixos.org/suggestions/by-id/63105) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-116273))

**MIME::Parser versions before 5.521 for Perl set no limit on the number of message parts by default, allowing memory exhaustion**
MIME::Parser versions before 5.521 for Perl set no limit on the number of message parts by default, allowing memory exhaustion.

The max_parts option defaulted to -1, which disables the limit, so a parser created with default settings builds an entity for every part however many a message has.

Version 5.521 sets max_parts to 1000 and max_depth to 64 by default. Setting either to -1 still removes the limit.

### References

- https://metacpan.org/release/DSKOLL/MIME-tools-5.521/changes (`release-notes`)

## Affected packages

- `perlPackages.MIMETools` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.MIMETools+in%3Atitle+-%3E+in%3Atitle))
  - 5.509@master
  - 5.509@release-26.05
- `perlPackages.MIMEtools` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.MIMEtools+in%3Atitle+-%3E+in%3Atitle))
  - 5.509@master
  - 5.509@release-26.05
- `perl5Packages.MIMETools` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.MIMETools+in%3Atitle+-%3E+in%3Atitle))
  - 5.509@master
  - 5.509@release-26.05
- `perl5Packages.MIMEtools` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.MIMEtools+in%3Atitle+-%3E+in%3Atitle))
  - 5.509@master
  - 5.509@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580525
