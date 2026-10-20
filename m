From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CVE-2026-111943 | eMudhra Intermediate CA Compromise tracking issue
Date: Tue, 20 Oct 2026 17:34:59 +0000
Message-ID: <576485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576485
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking issue for security fixes for [eMudhra Intermediate CA Compromise](https://emudhra.we-have-a-problem.com/)

### Mitigation
As of [2026-10-20 19:30 UTC](https://github.com/NixOS/nixpkgs/issues/576485#issuecomment-6299685087), nixos-{unstable,26.05}{,-small} have the mitigation.

The mitigation was implemented in the following PRs:
- https://github.com/NixOS/nixpkgs/pull/576390
- https://github.com/NixOS/nixpkgs/pull/576401

For the record, the mitigation works by blacklisting certificates as following:
```
security.pki.caCertificateBlacklist = [
  # CVE-2026-111943
  "Comodo AAA Services root"
  # https://hg-edge.mozilla.org/projects/nss/rev/26d38a0c3fb81e7fb2acedbaf4c42dd21dce0517
  "emSign ECC Root CA - G3"
  # https://hg-edge.mozilla.org/projects/nss/rev/8159223c48ceeb1273a1915bca95a517294ab0e0
  "emSign Root CA - C1"
  "emSign ECC Root CA - C3"
];
```

### nix-darwin

The same mitigation above should work verbatim for nix-darwin.

The mitigation is being implemented in the following PRs:
- https://github.com/nix-darwin/nix-darwin/pull/1876
- https://github.com/nix-darwin/nix-darwin/pull/1877

At the time of writing (2026-10-21 00:10 UTC) nix-darwin users are still affected in some scenarios currently due to sudo wiping `NIX_SSL_CERT_FILE`. See #570263 for a possible fix.

### Further reading
- https://emudhra.we-have-a-problem.com/
- LWN overview: https://lwn.net/Articles/1101643/
- Mozilla Bug Report (includes report of preliminary investigation): https://bugzilla.mozilla.org/show_bug.cgi?id=2083449#c11
- Mozilla dev-security-policy Mailing List: https://groups.google.com/a/mozilla.org/g/dev-security-policy/c/0R3XLJL6FuE
- Chrome Root Program: https://groups.google.com/a/mozilla.org/g/dev-security-policy/c/0R3XLJL6FuE/m/VAgSvefvAAAJ

### Programs embedding CA certificates

Tracking issue: #576475

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576485
