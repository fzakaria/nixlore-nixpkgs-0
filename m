From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tandoor Recipes has Cross-Space IDOR in SyncViewSet.query_synced_folder: missing space scoping on get_object_or_404
Date: Fri, 27 Mar 2026 11:37:03 +0000
Message-ID: <504044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504044
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28503](https://nvd.nist.gov/vuln/detail/CVE-2026-28503)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0793)
- affected package maintainers: cc @jvanbruegge

## Description

Tandoor Recipes is an application for managing recipes, planning meals, and building shopping lists. In versions prior to 2.6.0, the `SyncViewSet.query_synced_folder()` action in `cookbook/views/api.py` (line 903) fetches a Sync object using `get_object_or_404(Sync, pk=pk)` without including `space=request.space` in the filter. This allows an admin user in Space A to trigger sync operations (Dropbox/Nextcloud/Local import) on Sync configurations belonging to Space B, and view the resulting sync logs. Version 2.6.0 patches the issue.

Affected packages
- `tandoor-recipes` (2.5.3@nixos-25.11, 2.5.3@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/TandoorRecipes/recipes/security/advisories/GHSA-6qpw-gwcq-68fv
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504044
