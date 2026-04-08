From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: File Browser discloses text file content via /api/resources endpoint bypassing Perm.Download check
Date: Wed, 08 Apr 2026 12:22:29 +0000
Message-ID: <507924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507924
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35606](https://nvd.nist.gov/vuln/detail/CVE-2026-35606)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1003)
- affected package maintainers: cc @HritwikSinghal

## Description

File Browser is a file managing interface for uploading, deleting, previewing, renaming, and editing files within a specified directory. Prior to 2.63.1, the resourceGetHandler in http/resource.go returns full text file content without checking the Perm.Download permission flag. All three other content-serving endpoints (/api/raw, /api/preview, /api/subtitle) correctly verify this permission before serving content. A user with download: false can read any text file within their scope through two bypass paths. This vulnerability is fixed in 2.63.1.

## References

- [https://github.com/filebrowser/filebrowser/security/advisories/GHSA-67cg-cpj7-qgc9](https://github.com/filebrowser/filebrowser/security/advisories/GHSA-67cg-cpj7-qgc9) (`x_refsource_CONFIRM`)

Affected packages
- `filebrowser` (2.61.2@nixos-25.11, 2.61.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507924
