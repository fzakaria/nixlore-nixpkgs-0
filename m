From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immich: security issues < 3.3.0
Date: Sat, 31 Oct 2026 11:00:57 +0000
Message-ID: <581351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581351
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3270)

## [CVE-2026-119330](https://tracker.security.nixos.org/suggestions/by-id/64135) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119330))

**3.5 LOW** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Immich: A regular user can create SharedLink for album/asset belonging to another user through CreateSharedLink API**
Immich is a high-performance self-hosted photo and video management solution. Prior to 3.2.0, the shared-link creation API accepted albumId and assetIds as independent fields in server/src/services/shared-link.service.ts but authorized only the resource selected by the requested link type. An authenticated attacker who already knew a victim-owned asset UUID could select SharedLinkType.Album for an attacker-owned album while supplying that UUID in assetIds; SharedLinkService.create() persisted the unchecked association in shared_link_asset and made the victim asset available through the new anonymous shared-link credential. This exposed victim metadata, thumbnails, and the byte-identical original file and created a persistent sharing relationship that could be redistributed. This issue is fixed in version 3.2.0.

### References

- [https://github.com/immich-app/immich/security/advisories/GHSA-g4w3-c888-cr93](https://github.com/immich-app/immich/security/advisories/GHSA-g4w3-c888-cr93) (`x_refsource_CONFIRM`)
- [https://github.com/immich-app/immich/pull/30762](https://github.com/immich-app/immich/pull/30762) (`x_refsource_MISC`)
- [https://github.com/immich-app/immich/commit/6a61901e79972bbfe5690636a995e156219b9a8f](https://github.com/immich-app/immich/commit/6a61901e79972bbfe5690636a995e156219b9a8f) (`x_refsource_MISC`)
- [https://github.com/immich-app/immich/releases/tag/v3.2.0](https://github.com/immich-app/immich/releases/tag/v3.2.0) (`x_refsource_MISC`)

## [CVE-2026-119329](https://tracker.security.nixos.org/suggestions/by-id/64574) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119329))

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Immich: Partner "view-only" sharing leaks GPS coordinates of the sharer's archived assets via GET /api/map/markers**
Immich is a high-performance self-hosted photo and video management solution. Prior to 3.0.0, GET /api/map/markers used server/src/services/map.service.ts to add partner owner identifiers when withPartners=true, while server/src/repositories/map.repository.ts applied Archive visibility to every selected owner when isArchived=true. A view-only partner could therefore enumerate the GPS coordinates and existence of a sharer's archived photos or videos even though the timeline and direct-access paths exclude archived partner assets. The exposure is limited to location metadata and asset identifiers because image bytes remain protected by checkPartnerAccess. This issue is fixed in version 3.0.0.

### References

- [https://github.com/immich-app/immich/security/advisories/GHSA-hv27-723h-qfjq](https://github.com/immich-app/immich/security/advisories/GHSA-hv27-723h-qfjq) (`x_refsource_CONFIRM`)
- [https://github.com/immich-app/immich/pull/29028](https://github.com/immich-app/immich/pull/29028) (`x_refsource_MISC`)
- [https://github.com/immich-app/immich/commit/b633cc4f046f198bc11648c486e1e6e3f19d26d5](https://github.com/immich-app/immich/commit/b633cc4f046f198bc11648c486e1e6e3f19d26d5) (`x_refsource_MISC`)
- [https://github.com/immich-app/immich/releases/tag/v3.0.0](https://github.com/immich-app/immich/releases/tag/v3.0.0) (`x_refsource_MISC`)

### Additional comment
```
Needs something for 26.05
```
## [CVE-2026-119328](https://tracker.security.nixos.org/suggestions/by-id/64023) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119328))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**Immich: Unauthenticated filesystem path injection (arbitrary directory write + recursive delete) in the machine-learning service**
Immich is a high-performance self-hosted photo and video management solution. Prior to 3.3.0, the unauthenticated machine-learning /predict endpoint in machine-learning/immich_ml/main.py accepted an options object and passed its values into model construction in machine-learning/immich_ml/models/base.py without restricting security-sensitive parameters. An attacker with network access to the service could set cache_dir to an arbitrary writable path, causing model downloads to write there and causing clear_cache() to pass that path to shutil.rmtree() after selected model-loading failures. Depending on filesystem permissions and the selected path, this could modify files in mounted data locations or recursively delete an attacker-selected directory. The model-name allowlist prevents this issue from becoming arbitrary-model deserialization or code execution. This issue is fixed in version 3.3.0.

### References

- [https://github.com/immich-app/immich/security/advisories/GHSA-72rm-x7xr-v679](https://github.com/immich-app/immich/security/advisories/GHSA-72rm-x7xr-v679) (`x_refsource_CONFIRM`)
- [https://github.com/immich-app/immich/pull/31856](https://github.com/immich-app/immich/pull/31856) (`x_refsource_MISC`)
- [https://github.com/immich-app/immich/commit/ab159b81182f26a8943f5dd66b719e8cdaad4626](https://github.com/immich-app/immich/commit/ab159b81182f26a8943f5dd66b719e8cdaad4626) (`x_refsource_MISC`)
- [https://github.com/immich-app/immich/releases/tag/v3.3.0](https://github.com/immich-app/immich/releases/tag/v3.3.0) (`x_refsource_MISC`)

## Affected packages

- `immich` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+immich+in%3Atitle+-%3E+in%3Atitle))
  - 3.3.5@master
  - 2.7.5@release-26.05

## Affected package maintainers

@jvanbruegge, @dotlambda, @Scrumplex, @Titaniumtown, @diogotcorreia

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581351
