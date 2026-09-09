From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.HTMLFormHandler: security issues < 0.410002
Date: Wed, 09 Sep 2026 13:02:14 +0000
Message-ID: <561601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561601
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2540)

## [CVE-2026-85484](https://nvd.nist.gov/vuln/detail/CVE-2026-85484)

**HTML::FormHandler versions before 0.410002 for Perl render option group labels and radio button labels into HTML without escaping**
HTML::FormHandler versions before 0.410002 for Perl render option group labels and radio button labels into HTML without escaping.

The Select, RadioGroup, CheckboxGroup and HorizCheckboxGroup widgets render a group label unescaped, Select into a label attribute and the other three into element content. RadioGroup also renders each radio button's own label unescaped.

Any application whose option list is built from data rather than literals, using options_from, an options_fieldname method, or the DBIC model, allows attacker-influenced text in a label that can override the options or embed JavaScript in rendered pages.

### References

- https://metacpan.org/release/ABRAXXA/HTML-FormHandler-0.410002/changes (`release-notes`)
- https://github.com/gshank/html-formhandler/commit/49b562e0fed5146fc1a372c5fa8a879876b8841d.patch (`patch`)
- http://www.openwall.com/lists/oss-security/2026/09/08/16

### Affected packages

- `perlPackages.HTMLFormHandler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.HTMLFormHandler+in%3Atitle+-%3E+in%3Atitle))
  - 0.40068@nixos-26.05
  - 0.40068@nixos-unstable
- `perl5Packages.HTMLFormHandler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.HTMLFormHandler+in%3Atitle+-%3E+in%3Atitle))
  - 0.40068@nixos-26.05
  - 0.40068@nixos-unstable

## [CVE-2026-85485](https://nvd.nist.gov/vuln/detail/CVE-2026-85485)

**HTML::FormHandler versions before 0.410002 for Perl render some error messages into HTML without escaping**
HTML::FormHandler versions before 0.410002 for Perl render some error messages into HTML without escaping.

The Table form layout and the Bootstrap 2 and 3 wrappers splice each error string straight into the surrounding markup. Version 0.410000, the fix for CVE-2026-19872, escaped the equivalent values in the other layouts and wrappers, and 0.410002 extended that to these three.

Error messages that contain attacker-influenced content such as rejected field values could embed JavaScript in rendered pages.

### References

- https://metacpan.org/release/ABRAXXA/HTML-FormHandler-0.410002/changes (`release-notes`)
- https://github.com/gshank/html-formhandler/commit/2ea9e138dbfe231e317c13936abe6583217c807f.patch (`patch`)

### Affected packages

- `perlPackages.HTMLFormHandler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.HTMLFormHandler+in%3Atitle+-%3E+in%3Atitle))
  - 0.40068@nixos-26.05
  - 0.40068@nixos-unstable
- `perl5Packages.HTMLFormHandler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.HTMLFormHandler+in%3Atitle+-%3E+in%3Atitle))
  - 0.40068@nixos-26.05
  - 0.40068@nixos-unstable

## [CVE-2026-85630](https://nvd.nist.gov/vuln/detail/CVE-2026-85630)

**HTML::FormHandler versions before 0.410002 for Perl render field attributes into HTML without escaping using the process_attrs method**
HTML::FormHandler versions before 0.410002 for Perl render field attributes into HTML without escaping using the process_attrs method.

Any application with fields or field labels where some attributes are built from data rather than literals allows attacker-influenced text in an attribute value that can override the field attributes or embed JavaScript in rendered pages.

For example, the RadioGroup widget uses the process_attrs method via the render_option and wrap_radio methods.

### References

- https://metacpan.org/release/ABRAXXA/HTML-FormHandler-0.410002/changes (`release-notes`)
- https://github.com/gshank/html-formhandler/commit/a887271e91d755e6486a9f433ae932deb1d2c4a6.patch (`patch`)
- http://www.openwall.com/lists/oss-security/2026/09/08/18

### Affected packages

- `perlPackages.HTMLFormHandler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.HTMLFormHandler+in%3Atitle+-%3E+in%3Atitle))
  - 0.40068@nixos-26.05
  - 0.40068@nixos-unstable
- `perl5Packages.HTMLFormHandler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.HTMLFormHandler+in%3Atitle+-%3E+in%3Atitle))
  - 0.40068@nixos-26.05
  - 0.40068@nixos-unstable

## [CVE-2026-19872](https://nvd.nist.gov/vuln/detail/CVE-2026-19872)

**HTML::FormHandler versions before 0.410000 for Perl allow cross-site scripting via a submitted value rendered unescaped in an error message**
HTML::FormHandler versions before 0.410000 for Perl allow cross-site scripting via a submitted value rendered unescaped in an error message.

The wrappers and renderers that emit a form's errors interpolate the error string straight into HTML with no escaping. Two of the library's own messages, no_match and not_allowed, splice the submitted value into that string, and a failing type constraint puts the rejected value into the message it builds, which _apply_actions hands to add_error.

A field declared with a check regexp, a check list or a type constraint reaches those messages, with no custom validator and no non-default configuration. Errors rendered through an application's own escaping template layer rather than the library's rendering roles are not affected.

A request over the network that submits markup to such a field gets it back live inside the error span, running script in the victim's origin. Re-rendering a rejected value later gives the stored variant.

### References

- https://github.com/gshank/html-formhandler/commit/2574fdb4561f5c32d44cfbfbb3188345d49eb5a2.patch (`patch`)
- https://metacpan.org/release/ABRAXXA/HTML-FormHandler-0.410000/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/09/08/15

### Affected packages

- `perlPackages.HTMLFormHandler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.HTMLFormHandler+in%3Atitle+-%3E+in%3Atitle))
  - 0.40068@nixos-26.05
  - 0.40068@nixos-unstable
- `perl5Packages.HTMLFormHandler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.HTMLFormHandler+in%3Atitle+-%3E+in%3Atitle))
  - 0.40068@nixos-26.05
  - 0.40068@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/561601
