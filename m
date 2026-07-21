From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.YAMLSyck: security issues < 1.47
Date: Tue, 21 Jul 2026 10:52:19 +0000
Message-ID: <544143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544143
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2193)

## [CVE-2026-13713](https://nvd.nist.gov/vuln/detail/CVE-2026-13713)

**YAML::Syck versions before 1.47 for Perl allow a use-after-free and double-free via an anchor node freed while still on the parser value stack**
YAML::Syck versions before 1.47 for Perl allow a use-after-free and double-free via an anchor node freed while still on the parser value stack.

In the bundled libsyck, when an anchor name is redefined or removed, syck_hdlr_add_anchor and syck_hdlr_remove_anchor free the node stored under that name with syck_free_node. That node can still be live on the parser's value stack, so syck_hdlr_add_node reaches it again and frees it a second time. On a normal build the 48-byte node chunk is freed twice and the interpreter aborts. Anchors need no special flags, so this is reached on the default Load path, and a 7-byte document that redefines an anchor triggers it.

Any caller that runs Load or LoadFile on an untrusted document that redefines an anchor mid-parse crashes the interpreter, a denial of service.

### References

- https://metacpan.org/release/TODDR/YAML-Syck-1.47/changes (`release-notes`)
- https://github.com/toddr/YAML-Syck/commit/44c90a109ec3215ee7ce747bd11209835e123d8b.patch (`patch`)

### Affected packages

- `perlPackages.YAMLSyck` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.YAMLSyck+in%3Atitle+-%3E+in%3Atitle))
  - 1.45@nixos-26.05
  - 1.45@nixos-unstable
- `perl5Packages.YAMLSyck` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.YAMLSyck+in%3Atitle+-%3E+in%3Atitle))
  - 1.45@nixos-26.05
  - 1.45@nixos-unstable

## [CVE-2026-57077](https://nvd.nist.gov/vuln/detail/CVE-2026-57077)

**YAML::Syck versions before 1.47 for Perl allow an out-of-bounds read via an unbounded newline scan in newline_len**
YAML::Syck versions before 1.47 for Perl allow an out-of-bounds read via an unbounded newline scan in newline_len.

In the bundled libsyck newline_len and is_newline dereference the scan pointer, and the following byte for a "\r\n" pair, with no NUL-terminator or bounds check. During block-scalar lexing at a document boundary the scan runs one byte past the heap lexer buffer. This is an incomplete fix of CVE-2025-11683, on a lexer path the earlier fix did not cover.

Any caller that runs Load or LoadFile on an untrusted document with a block scalar at a document boundary reaches the over-read.

### References

- https://metacpan.org/release/TODDR/YAML-Syck-1.47/changes (`release-notes`)
- https://github.com/toddr/YAML-Syck/commit/44c90a109ec3215ee7ce747bd11209835e123d8b.patch (`patch`)
- https://www.cve.org/CVERecord?id=CVE-2025-11683 (`related`)

### Affected packages

- `perlPackages.YAMLSyck` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.YAMLSyck+in%3Atitle+-%3E+in%3Atitle))
  - 1.45@nixos-26.05
  - 1.45@nixos-unstable
- `perl5Packages.YAMLSyck` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.YAMLSyck+in%3Atitle+-%3E+in%3Atitle))
  - 1.45@nixos-26.05
  - 1.45@nixos-unstable

## [CVE-2026-57075](https://nvd.nist.gov/vuln/detail/CVE-2026-57075)

**YAML::Syck versions before 1.47 for Perl allow an out-of-bounds read via a signed-char lookup-table index in syck_base64dec**
YAML::Syck versions before 1.47 for Perl allow an out-of-bounds read via a signed-char lookup-table index in syck_base64dec.

The base64 decoder in the bundled libsyck indexes the 256-entry static table b64_xtable with a signed char, so any !!binary byte >= 0x80 sign-extends to a negative index and reads before the table. The decoder receives the raw bytes of any !!binary node, a standard YAML type not gated by $LoadBlessed or $LoadCode, so it is reached on the default Load path.

Any caller that runs Load or LoadFile on an untrusted document containing a !!binary scalar with a high-bit byte triggers the read, and the value read can surface in the decoded result.

### References

- https://metacpan.org/release/TODDR/YAML-Syck-1.47/changes (`release-notes`)
- https://github.com/toddr/YAML-Syck/commit/44c90a109ec3215ee7ce747bd11209835e123d8b.patch (`patch`)

### Affected packages

- `perlPackages.YAMLSyck` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.YAMLSyck+in%3Atitle+-%3E+in%3Atitle))
  - 1.45@nixos-26.05
  - 1.45@nixos-unstable
- `perl5Packages.YAMLSyck` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.YAMLSyck+in%3Atitle+-%3E+in%3Atitle))
  - 1.45@nixos-26.05
  - 1.45@nixos-unstable

## [CVE-2026-57076](https://nvd.nist.gov/vuln/detail/CVE-2026-57076)

**YAML::Syck versions before 1.47 for Perl allow a heap use-after-free via an anchor name reused as an anchors-table key in syck_hdlr_add_anchor**
YAML::Syck versions before 1.47 for Perl allow a heap use-after-free via an anchor name reused as an anchors-table key in syck_hdlr_add_anchor.

In the bundled libsyck an anchor name allocated by syck_strndup is stored both as node->anchor, freed when the node is freed, and as the key in the parser's anchors table. Freeing the node frees the shared key, and a later anchor redefinition makes st_delete compare against the freed key, so st_strcmp reads freed heap memory. Anchors are a standard YAML feature and need no special flags, so this is reached on the default Load path.

Any caller that runs Load or LoadFile on an untrusted document that redefines an anchor reaches the read of freed memory.

### References

- https://metacpan.org/release/TODDR/YAML-Syck-1.47/changes (`release-notes`)
- https://github.com/toddr/YAML-Syck/commit/44c90a109ec3215ee7ce747bd11209835e123d8b.patch (`patch`)

### Affected packages

- `perlPackages.YAMLSyck` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.YAMLSyck+in%3Atitle+-%3E+in%3Atitle))
  - 1.45@nixos-26.05
  - 1.45@nixos-unstable
- `perl5Packages.YAMLSyck` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.YAMLSyck+in%3Atitle+-%3E+in%3Atitle))
  - 1.45@nixos-26.05
  - 1.45@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544143
