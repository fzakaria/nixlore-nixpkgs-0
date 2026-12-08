From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.filelock: security issues < 4.3.0
Date: Tue, 08 Dec 2026 14:14:13 +0000
Message-ID: <599322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599322
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3841)

## [CVE-2026-144391](https://tracker.security.nixos.org/suggestions/by-id/84034) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144391))

**3.6 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**filelock: Writable strict sentinel can admit a soft lock beside its holder**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, on POSIX, a new StrictSoftFileLock sentinel can inherit group or other write permission. An account with that access can change the sentinel so that a SoftFileLock client enters the protected section while the strict lock remains held. This affects applications sharing a path between strict and legacy soft locks. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/985](https://github.com/tox-dev/filelock/pull/985) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-q5j8-xrw5-8mhf](https://github.com/tox-dev/filelock/security/advisories/GHSA-q5j8-xrw5-8mhf) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/d746e455b427ec3139ee36596cd226c0bf6d4484](https://github.com/tox-dev/filelock/commit/d746e455b427ec3139ee36596cd226c0bf6d4484) (`x_refsource_MISC`)

## [CVE-2026-144403](https://tracker.security.nixos.org/suggestions/by-id/84246) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144403))

**2.5 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**filelock: Mixed strict and soft locks can overlap after foreign sentinel removal**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, on POSIX, a StrictSoftFileLock holder and a soft-lock client using the same path could both enter their critical sections if another account owned the sentinel in a shared sticky directory. This compromises mutual exclusion during a mixed-client migration. The report established overlapping holds. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/992](https://github.com/tox-dev/filelock/pull/992) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-6w8w-m5rc-xhvp](https://github.com/tox-dev/filelock/security/advisories/GHSA-6w8w-m5rc-xhvp) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/7daf40d54221471123a76a66714120facd26bcb1](https://github.com/tox-dev/filelock/commit/7daf40d54221471123a76a66714120facd26bcb1) (`x_refsource_MISC`)

## [CVE-2026-144394](https://tracker.security.nixos.org/suggestions/by-id/84406) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144394))

**2.2 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:R/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**filelock: SoftReadWriteLock admits overlapping writers after directory inode reuse**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, on Linux, two processes can both hold a SoftReadWriteLock write lock after its protocol directory is removed while a lock instance remains alive. This requires another account able to replace directories in the shared location and filesystem reuse of a previously trusted inode number. The overlap was confirmed on ext4, without a compromise notification. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/988](https://github.com/tox-dev/filelock/pull/988) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-fff3-xpx8-wvvv](https://github.com/tox-dev/filelock/security/advisories/GHSA-fff3-xpx8-wvvv) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/45ad9959a4ab8b78fc701db9b4947517f54fb232](https://github.com/tox-dev/filelock/commit/45ad9959a4ab8b78fc701db9b4947517f54fb232) (`x_refsource_MISC`)

## [CVE-2026-144340](https://tracker.security.nixos.org/suggestions/by-id/84552) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144340))

**4.7 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**filelock: Untrusted lock waits can stall release of private async locks**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, concurrent AsyncSoftReadWriteLock waits could occupy every worker in the default executor and delay the release of an unrelated private lock in the same process. This requires enough simultaneous waits and a workload that uses lock paths another account can influence, such as a group-writable, non-sticky directory. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/1073](https://github.com/tox-dev/filelock/pull/1073) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-c7vg-7rqj-fjhq](https://github.com/tox-dev/filelock/security/advisories/GHSA-c7vg-7rqj-fjhq) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/80485f8e43c13bc7f84bbdbd4b58d4b227ddb7de](https://github.com/tox-dev/filelock/commit/80485f8e43c13bc7f84bbdbd4b58d4b227ddb7de) (`x_refsource_MISC`)

## [CVE-2026-144385](https://tracker.security.nixos.org/suggestions/by-id/84734) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144385))

**3.6 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**filelock: ReadWriteLock write holds overlap after WAL header race**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, two ReadWriteLock callers can both enter write critical sections if another account can modify their shared SQLite lock database. The overlap can occur when the database changes to write-ahead logging (WAL) while acquisition is waiting. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/980](https://github.com/tox-dev/filelock/pull/980) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-vggp-mrgc-7g8j](https://github.com/tox-dev/filelock/security/advisories/GHSA-vggp-mrgc-7g8j) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/2ed77b40eda2bc7fbd0e14a5cad175295f4973b6](https://github.com/tox-dev/filelock/commit/2ed77b40eda2bc7fbd0e14a5cad175295f4973b6) (`x_refsource_MISC`)

## [CVE-2026-144383](https://tracker.security.nixos.org/suggestions/by-id/84873) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144383))

**3.6 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**filelock: Failed async release can unlock under a later holder**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, an async lock can lose mutual exclusion after executor submission raises during release. A thread pool may already have queued the release. If the application reuses the same lock instance, that release can run during a later hold and allow another process to enter. On Linux, a local account sharing the application’s process and thread quota could trigger the submission failure. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/986](https://github.com/tox-dev/filelock/pull/986) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-8gxc-gmm5-cjc4](https://github.com/tox-dev/filelock/security/advisories/GHSA-8gxc-gmm5-cjc4) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/2e1e1f6dca24f18cde0e8badda5ccaa444f63809](https://github.com/tox-dev/filelock/commit/2e1e1f6dca24f18cde0e8badda5ccaa444f63809) (`x_refsource_MISC`)

## [CVE-2026-144353](https://tracker.security.nixos.org/suggestions/by-id/83979) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144353))

**3.3 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:R/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**filelock: ReadWriteLock can delete a private file from a leftover SQLite journal**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, a ReadWriteLock database can retain an untrusted SQLite journal after its directory changes from shared to private. Opening the database can delete an unrelated file that the locking account has permission to read and remove. Changing directory permissions does not remove existing journals. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/976](https://github.com/tox-dev/filelock/pull/976) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-hjx8-83j4-9x3q](https://github.com/tox-dev/filelock/security/advisories/GHSA-hjx8-83j4-9x3q) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/4c4010fc87a432a903c2ea8a2766d9b6f4a66000](https://github.com/tox-dev/filelock/commit/4c4010fc87a432a903c2ea8a2766d9b6f4a66000) (`x_refsource_MISC`)

## [CVE-2026-144395](https://tracker.security.nixos.org/suggestions/by-id/84480) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144395))

**4.4 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:L/UI:R/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**filelock: ReadWriteLock can overwrite victim-owned files through a directory swap**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, on POSIX, another account with rename access in a shared, non-sticky lock directory can redirect a SQLite-backed ReadWriteLock operation to a file writable by the locking process. A cross-account overwrite was confirmed on Linux. The affected setup also required a victim-owned directory that the other account could previously read. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/1096](https://github.com/tox-dev/filelock/pull/1096) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-22wc-j8c9-7gxg](https://github.com/tox-dev/filelock/security/advisories/GHSA-22wc-j8c9-7gxg) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/d7324f591a2532e28427dae342d73680cc4cf6e7](https://github.com/tox-dev/filelock/commit/d7324f591a2532e28427dae342d73680cc4cf6e7) (`x_refsource_MISC`)

## [CVE-2026-144338](https://tracker.security.nixos.org/suggestions/by-id/84510) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144338))

**3.3 LOW** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**filelock: Shared-directory entries delay read-write locks beyond timeout**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, on POSIX, another account with write access to the parent directory of a SQLite lock database can make ReadWriteLock initialization and acquisition run past their requested timeout, even when the lock is free. AsyncReadWriteLock constructs the same backend on the event-loop thread, so a slow initialization can also delay other tasks. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/1096](https://github.com/tox-dev/filelock/pull/1096) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-5qxg-3g64-7g62](https://github.com/tox-dev/filelock/security/advisories/GHSA-5qxg-3g64-7g62) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/d7324f591a2532e28427dae342d73680cc4cf6e7](https://github.com/tox-dev/filelock/commit/d7324f591a2532e28427dae342d73680cc4cf6e7) (`x_refsource_MISC`)

## [CVE-2026-144342](https://tracker.security.nixos.org/suggestions/by-id/84198) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144342))

**2.5 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**filelock: Read-only local account can stall strict lock acquisition on Windows**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, on Windows, a local account with read access to a shared strict-lock claims directory can delay a later StrictSoftFileLock acquisition beyond its timeout. This requires an aged private record left by an interrupted acquisition. The observed effect was a delayed acquisition. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/1045](https://github.com/tox-dev/filelock/pull/1045) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-jcqr-c9r9-vgjh](https://github.com/tox-dev/filelock/security/advisories/GHSA-jcqr-c9r9-vgjh) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/856b39c59e8dd6c85ef381927b8a76d369c108e5](https://github.com/tox-dev/filelock/commit/856b39c59e8dd6c85ef381927b8a76d369c108e5) (`x_refsource_MISC`)

## [CVE-2026-144335](https://tracker.security.nixos.org/suggestions/by-id/84481) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144335))

**4.7 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**filelock: Failed async lock construction disables fork resets for other locks**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, on POSIX, an AsyncReadWriteLock constructor failure could prevent a forked child from resetting unrelated locks, including locks in private directories. The process had to retain the failed construction and then fork. A local account able to populate an optional lock path could cause the initial failure. Overlapping holds were demonstrated only when the child reused an active SQLite lock before exec, an unsupported operation. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/1031](https://github.com/tox-dev/filelock/pull/1031) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-cx2x-xp53-fq3w](https://github.com/tox-dev/filelock/security/advisories/GHSA-cx2x-xp53-fq3w) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/c427c56c6df5f95f5cf0ff9c075f76a775df1a0d](https://github.com/tox-dev/filelock/commit/c427c56c6df5f95f5cf0ff9c075f76a775df1a0d) (`x_refsource_MISC`)

## [CVE-2026-144351](https://tracker.security.nixos.org/suggestions/by-id/84674) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144351))

**3.6 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**filelock: SoftFileLock recovery can admit two holders through a foreign-owned record**
filelock is a platform-independent file lock for Python. From 4.2.1 until 4.3.0, during stale-marker recovery, SoftFileLock can admit two holders when a foreign-owned recovery record can reach the public lock path and another account can create entries in a shared sticky lock directory. This requires a POSIX filesystem that supports atomic name exchange. An affected caller can enter a critical section while its peer still holds the lock. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/975](https://github.com/tox-dev/filelock/pull/975) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-69rv-9gxw-r2jh](https://github.com/tox-dev/filelock/security/advisories/GHSA-69rv-9gxw-r2jh) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/dc52a59fe437d6470e24127759af30a0952bab6a](https://github.com/tox-dev/filelock/commit/dc52a59fe437d6470e24127759af30a0952bab6a) (`x_refsource_MISC`)

## [CVE-2026-144392](https://tracker.security.nixos.org/suggestions/by-id/84934) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144392))

**3.3 LOW** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**filelock: Read-only oplock can hold strict lock acquisition past its timeout**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, on Windows, a local account with read access to an idle StrictSoftFileLock sentinel can delay acquisition beyond the requested timeout. A Windows opportunistic lock (oplock) on the sentinel can keep the caller’s thread waiting inside the operating system, including during a nonblocking acquisition. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/987](https://github.com/tox-dev/filelock/pull/987) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-f37p-fqrx-f498](https://github.com/tox-dev/filelock/security/advisories/GHSA-f37p-fqrx-f498) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/5aa061c429efcaec93df35f453a7e7c8299e0449](https://github.com/tox-dev/filelock/commit/5aa061c429efcaec93df35f453a7e7c8299e0449) (`x_refsource_MISC`)

## [CVE-2026-144349](https://tracker.security.nixos.org/suggestions/by-id/85165) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144349))

**4.4 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**filelock: ReadWriteLock can remove unrelated empty directories**
filelock is a platform-independent file lock for Python. From 4.2.1 until 4.3.0, on POSIX, ReadWriteLock can remove empty directories from an unrelated directory owned by the locking account. This requires a shared parent without the sticky bit where another local account can rename directories. The confirmed impact is confined to empty directories. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/973](https://github.com/tox-dev/filelock/pull/973) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-jcf5-mpj4-xfg8](https://github.com/tox-dev/filelock/security/advisories/GHSA-jcf5-mpj4-xfg8) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/f000cc7dc095718273ae26c959072c0d9a50ff7d](https://github.com/tox-dev/filelock/commit/f000cc7dc095718273ae26c959072c0d9a50ff7d) (`x_refsource_MISC`)

## [CVE-2026-144384](https://tracker.security.nixos.org/suggestions/by-id/84312) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144384))

**2.5 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**filelock: Soft locks admit overlapping holders with a foreign procfs mount**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, on Linux, a soft lock can mistake a live holder for a stale one when the locking processes see a /proc mount from a different PID namespace. If the same numeric PID identifies an unrelated process in that namespace, changes to that process can allow two holders into the protected section at the same time. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/983](https://github.com/tox-dev/filelock/pull/983) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-h4mc-mqxc-5vrm](https://github.com/tox-dev/filelock/security/advisories/GHSA-h4mc-mqxc-5vrm) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/245f523d3414792c5e6640f0483c2d8cff9704ed](https://github.com/tox-dev/filelock/commit/245f523d3414792c5e6640f0483c2d8cff9704ed) (`x_refsource_MISC`)

## [CVE-2026-144382](https://tracker.security.nixos.org/suggestions/by-id/84339) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144382))

**3.6 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**filelock: Linux overflow UID can admit attacker-owned lock trees**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, a Linux user namespace can report the same overflow UID for unrelated host accounts. When the namespace shares a sticky lock directory with the host, SoftReadWriteLock can accept another account's protocol tree as trusted and admit a reader while a writer holds the lock. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/977](https://github.com/tox-dev/filelock/pull/977) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-7mx6-8qvh-pvc4](https://github.com/tox-dev/filelock/security/advisories/GHSA-7mx6-8qvh-pvc4) (`x_refsource_CONFIRM`)

## [CVE-2026-144352](https://tracker.security.nixos.org/suggestions/by-id/84680) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144352))

**3.6 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**filelock: ReadWriteLock write holds overlap on read-only SQLite header**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, two ReadWriteLock callers can both acquire a write lock if the shared SQLite database advertises a write format that SQLite treats as read-only. Another account needs write access to the lock database. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/979](https://github.com/tox-dev/filelock/pull/979) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-v72p-9mx4-gh3c](https://github.com/tox-dev/filelock/security/advisories/GHSA-v72p-9mx4-gh3c) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/2fa1dd6bf4341a78a511374e710bb2967ea28092](https://github.com/tox-dev/filelock/commit/2fa1dd6bf4341a78a511374e710bb2967ea28092) (`x_refsource_MISC`)

## [CVE-2026-144381](https://tracker.security.nixos.org/suggestions/by-id/84946) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144381))

**3.6 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**filelock: Strict soft lock can chmod unrelated directory**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, in a group-writable directory without the sticky bit, StrictSoftFileLock can mistake an unrelated directory owned by the locking account for its coordination directory. It can change that directory's permissions and create a claims directory inside it, disrupting access for other users. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/978](https://github.com/tox-dev/filelock/pull/978) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-gqj6-5294-r46r](https://github.com/tox-dev/filelock/security/advisories/GHSA-gqj6-5294-r46r) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/f028e2bea5e8c45c47b30a9c33ec38b015d5da22](https://github.com/tox-dev/filelock/commit/f028e2bea5e8c45c47b30a9c33ec38b015d5da22) (`x_refsource_MISC`)

## [CVE-2026-144350](https://tracker.security.nixos.org/suggestions/by-id/85053) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144350))

**3.6 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**filelock: SoftFileLock recovery can admit two holders through a live break name**
filelock is a platform-independent file lock for Python. From 4.2.1 until 4.3.0, on POSIX filesystems with atomic name exchange, SoftFileLock can misidentify an active recovery record as abandoned. If another local account can create markers in the shared sticky lock directory, racing recoveries can let two holders enter the same critical section. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/974](https://github.com/tox-dev/filelock/pull/974) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-gvhc-qmqx-22pq](https://github.com/tox-dev/filelock/security/advisories/GHSA-gvhc-qmqx-22pq) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/13dae4c0aa28c09681864addc9e0cda322fa1e13](https://github.com/tox-dev/filelock/commit/13dae4c0aa28c09681864addc9e0cda322fa1e13) (`x_refsource_MISC`)

## [CVE-2026-144405](https://tracker.security.nixos.org/suggestions/by-id/83991) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144405))

**2.5 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**FileLock on Unix lets two processes hold one lock after another user removes the lock file**
filelock is a platform-independent file lock for Python. From 3.13.2 until 4.2.12, on Unix, FileLock locks a regular file that already exists at the lock path, including one another local account created. Under a sticky directory such as /tmp that account owns the file and may remove it while a process holds the lock. The next process to acquire the lock creates and locks a new file at the same path, so two processes hold the same exclusive lock. oss-security-shopify reported this through private vulnerability reporting as GHSA-386w-3w6q-9c53, received on 17 November 2026. The affected native Unix lock is UnixFileLock, which FileLock selects where fcntl is available. Two cooperating processes run the protected section at the same time, so whatever the application guards with the lock can be written twice or left inconsistent. The attacker gains no access to that resource and no code execution. What the overlap costs depends on the application and is not established here. This issue is fixed in version 4.2.12.

### References

- [https://github.com/tox-dev/filelock/pull/968](https://github.com/tox-dev/filelock/pull/968) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.2.12](https://github.com/tox-dev/filelock/releases/tag/4.2.12) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-386w-3w6q-9c53](https://github.com/tox-dev/filelock/security/advisories/GHSA-386w-3w6q-9c53) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/571eb998ea65c1cdd54157c70e4c592e6ac3cd04](https://github.com/tox-dev/filelock/commit/571eb998ea65c1cdd54157c70e4c592e6ac3cd04) (`x_refsource_MISC`)

## [CVE-2026-144404](https://tracker.security.nixos.org/suggestions/by-id/84178) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144404))

**3.3 LOW** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**filelock: Read-only handles can strand strict lock claims on Windows**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, on Windows, a process with read access to strict-lock claims can cause StrictSoftFileLock.release() to fail. A published claim can continue blocking later acquisitions after the reader closes its handle. The handle behavior was confirmed on Windows 11. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/989](https://github.com/tox-dev/filelock/pull/989) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-qhq2-c99f-cqjv](https://github.com/tox-dev/filelock/security/advisories/GHSA-qhq2-c99f-cqjv) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/51978e4a4bf433ec6c2d21b1b95baf9547f43b91](https://github.com/tox-dev/filelock/commit/51978e4a4bf433ec6c2d21b1b95baf9547f43b91) (`x_refsource_MISC`)

## [CVE-2026-144333](https://tracker.security.nixos.org/suggestions/by-id/84251) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144333))

**3.3 LOW** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**filelock: Planted claims delay bounded StrictSoftFileLock acquires**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, if another local account can write to a StrictSoftFileLock claims directory, a crowded directory can delay nonblocking and timed acquisitions and increase the caller's memory use. The effect concerns availability of that shared lock. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/1040](https://github.com/tox-dev/filelock/pull/1040) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-f65c-c2qh-wf3m](https://github.com/tox-dev/filelock/security/advisories/GHSA-f65c-c2qh-wf3m) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/158c903aa40ee3adcacd928cbb270223bd6bc8be](https://github.com/tox-dev/filelock/commit/158c903aa40ee3adcacd928cbb270223bd6bc8be) (`x_refsource_MISC`)

## [CVE-2026-144336](https://tracker.security.nixos.org/suggestions/by-id/84788) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144336))

**3.3 LOW** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**filelock: Crafted lock database delays free ReadWriteLock acquisition**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, if another local account can create or modify a SQLite lock database, loading its schema can consume CPU past the acquisition timeout even when the lock is free. Both ReadWriteLock and AsyncReadWriteLock load the schema. Tests confirmed a finite timeout overrun. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/1035](https://github.com/tox-dev/filelock/pull/1035) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-qg3h-xpfc-449f](https://github.com/tox-dev/filelock/security/advisories/GHSA-qg3h-xpfc-449f) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/780b93afc5873c9c0ba979e2cec07761b596a554](https://github.com/tox-dev/filelock/commit/780b93afc5873c9c0ba979e2cec07761b596a554) (`x_refsource_MISC`)

## [CVE-2026-144341](https://tracker.security.nixos.org/suggestions/by-id/84818) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144341))

**2.5 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**filelock: Readable database oplock delays async cancellation on Windows**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, on Windows, another local account with read access to a SQLite lock database can delay cancellation of an AsyncReadWriteLock acquisition. The task and application shutdown can wait past the task deadline, up to the lock's own timeout. Older databases and deliberately shared databases may grant the necessary access. The delay is caused by a Windows opportunistic lock (oplock). This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/1059](https://github.com/tox-dev/filelock/pull/1059) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-x9cq-qqfm-8972](https://github.com/tox-dev/filelock/security/advisories/GHSA-x9cq-qqfm-8972) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/2a7f045f0e000e9e554f07ab6aebd4c3adbbda22](https://github.com/tox-dev/filelock/commit/2a7f045f0e000e9e554f07ab6aebd4c3adbbda22) (`x_refsource_MISC`)

## [CVE-2026-144386](https://tracker.security.nixos.org/suggestions/by-id/84857) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144386))

**2.5 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**filelock: SoftReadWriteLock heartbeat overwrites victim-owned files after inode reuse**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, a SoftReadWriteLock heartbeat can overwrite the beginning of an unrelated file with holder-record data. This requires a shared directory where another account can rename entries and a filesystem that reuses inode numbers. The overwrite was confirmed on ext4. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/982](https://github.com/tox-dev/filelock/pull/982) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-x3f4-g3q6-f985](https://github.com/tox-dev/filelock/security/advisories/GHSA-x3f4-g3q6-f985) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/184931a64dd221e68f41586bcab91a2f9e59b419](https://github.com/tox-dev/filelock/commit/184931a64dd221e68f41586bcab91a2f9e59b419) (`x_refsource_MISC`)

## [CVE-2026-144388](https://tracker.security.nixos.org/suggestions/by-id/84064) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144388))

**2.5 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**filelock: Temporary-directory exhaustion can expose files through strict lock publication**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, on Unix, temporary-directory exhaustion during filelock import can disable a safeguard in StrictSoftFileLock publication. A local account with rename access to entries in a shared, non-sticky lock directory can gain read access to a file on the same filesystem. The confirmed case involved a world-readable file whose enclosing directory prevented access. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/990](https://github.com/tox-dev/filelock/pull/990) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-8f2v-28m2-26xx](https://github.com/tox-dev/filelock/security/advisories/GHSA-8f2v-28m2-26xx) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/57a8d6498cfe807a6c53598e36ce29a790b8fc6b](https://github.com/tox-dev/filelock/commit/57a8d6498cfe807a6c53598e36ce29a790b8fc6b) (`x_refsource_MISC`)

## [CVE-2026-144393](https://tracker.security.nixos.org/suggestions/by-id/84070) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144393))

**2.5 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**filelock: SoftReadWriteLock admits overlapping writers through a moved writable tree**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, on POSIX, SoftReadWriteLock can accept a protocol directory whose owner it trusts but whose permissions allow another account to write. In a shared sticky lock location, an account with control over such a directory can cause two processes to hold write locks concurrently without a compromise notification. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/988](https://github.com/tox-dev/filelock/pull/988) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-jw9g-h6rh-jp8v](https://github.com/tox-dev/filelock/security/advisories/GHSA-jw9g-h6rh-jp8v) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/45ad9959a4ab8b78fc701db9b4947517f54fb232](https://github.com/tox-dev/filelock/commit/45ad9959a4ab8b78fc701db9b4947517f54fb232) (`x_refsource_MISC`)

## [CVE-2026-144387](https://tracker.security.nixos.org/suggestions/by-id/84094) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144387))

**3.3 LOW** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**filelock: SoftReadWriteLock timeout overrun on growing generation log**
filelock is a platform-independent file lock for Python. Prior to 4.3.0, an account with write access to a SoftReadWriteLock generation directory can keep an acquisition scanning beyond its timeout and consume CPU. The overrun was confirmed during write acquisition. This issue is fixed in version 4.3.0.

### References

- [https://github.com/tox-dev/filelock/pull/981](https://github.com/tox-dev/filelock/pull/981) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/releases/tag/4.3.0](https://github.com/tox-dev/filelock/releases/tag/4.3.0) (`x_refsource_MISC`)
- [https://github.com/tox-dev/filelock/security/advisories/GHSA-j77v-qg7h-37qr](https://github.com/tox-dev/filelock/security/advisories/GHSA-j77v-qg7h-37qr) (`x_refsource_CONFIRM`)
- [https://github.com/tox-dev/filelock/commit/6f0f71da7a85346c59176371054cfc9718e492e8](https://github.com/tox-dev/filelock/commit/6f0f71da7a85346c59176371054cfc9718e492e8) (`x_refsource_MISC`)

## Affected packages

- `python313Packages.filelock` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.filelock+in%3Atitle))
  - 4.2.4@master
  - 3.20.3@release-26.05
  - 4.2.4@release-26.11
- `python314Packages.filelock` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.filelock+in%3Atitle))
  - 4.2.4@master
  - 3.20.3@release-26.05
  - 4.2.4@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599322
