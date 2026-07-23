From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Duplicati backup software v2.3.0.1 is vulnerable to an incorrect permission assignment vulnerability
Date: Thu, 23 Jul 2026 19:13:33 +0000
Message-ID: <544977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544977
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2247)

## [CVE-2026-16157](https://nvd.nist.gov/vuln/detail/CVE-2026-16157)

**Duplicati backup software v2.3.0.1 is vulnerable to an incorrect permission assignment vulnerability**
Duplicati v2.3.0.1 backup software gives Authenticated Users MODIFY permissions that propagate to all subdirectories. Installing the software outside of the Program Files directory, or on a custom path, creates a LocalSystem service running from a directory that any standard local user can write to. A standard local user can overwrite any DLL in the service directory. On service restart, the OS loads the attacker's DLL before any managed code runs, executing arbitrary code as SYSTEM.

### References

- https://kb.cert.org/vuls/id/847406
- https://www.kb.cert.org/vuls/id/847406

### Affected packages

- `duplicati` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+duplicati+in%3Atitle+-%3E+in%3Atitle))
  - 2.3.0.1@nixos-26.05
  - 2.3.0.3@nixos-unstable
Affected package maintainers: cc @puiyq, @nyanloutre, @Bot-wxt1221

### Additional comment
```
Needs some backports to stable
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544977
