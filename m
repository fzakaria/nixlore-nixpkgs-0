From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gethostbyaddr and gethostbyaddr_r return invalid DNS hostnames
Date: Mon, 23 Mar 2026 11:23:43 +0000
Message-ID: <502536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502536
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-4438](https://nvd.nist.gov/vuln/detail/CVE-2026-4438)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0689)
- affected package maintainers: cc @infinisil, @Ma27, @ConnorBaker, @balsoft, @pyrox0, @06kellyjac, @emilytrau, @Artturin, @Gskartwii, @Ericson2314, @siraben, @alejandrosame

## Description

Calling gethostbyaddr or gethostbyaddr_r with a configured nsswitch.conf that specifies the library's DNS backend in the GNU C library version 2.34 to version 2.43 could result in an invalid DNS hostname being returned to the caller in violation of the DNS specification.

Affected packages
- `libc` (2.40-218@nixos-25.11, 2.42-51@nixos-unstable)
- `glibc` (2.40-218@nixos-25.11, 2.42-51@nixos-unstable)
- `minimal-bootstrap.glibc` (2.42@nixos-unstable)

## Additional comment
```
Proposed patch: https://inbox.sourceware.org/libc-alpha/20260320194250.1089143-1-carlos@redhat.com/
Proposed advisory: https://inbox.sourceware.org/libc-alpha/20260320194804.1089897-2-carlos@redhat.com/
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502536
