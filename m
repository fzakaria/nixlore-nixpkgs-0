From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: salt: security issues < 3008.6, < 3007.18
Date: Tue, 08 Dec 2026 14:12:49 +0000
Message-ID: <599318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599318
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3838)

## [CVE-2026-41866](https://tracker.security.nixos.org/suggestions/by-id/84096) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-41866))

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Zip Slip via symlinks in archive.unzip**
Symlink entries in a ZIP archive were created by archive.unzip without validating that their targets stayed inside the extraction directory. An eauth user with permission to call archive.unzip or archive.extracted and who can supply a crafted ZIP file can create arbitrary symlinks on a minion, which can lead to file reads or writes outside the extraction directory.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-59325](https://tracker.security.nixos.org/suggestions/by-id/84379) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-59325))

**8.1 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**GPG signature verification skipped for pkg.installed sources on RPM systems**
pkg.installed and pkg.install skipped GPG signature verification for packages installed with the sources parameter on RPM-based systems (yum, dnf, dnf5, and zypper), even with the default skip_verify: False. A package installed by file path through sources was never checked for a valid signature, so an unsigned or tampered RPM could be installed even though signature verification was expected.

### References

- https://github.com/saltstack/salt/issues/69905 (`issue-tracking`)
- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-47810](https://tracker.security.nixos.org/suggestions/by-id/84373) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-47810))

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**CORS origin reflection and OPTIONS session bypass in salt-api (CherryPy)**
The CherryPy REST API reflected the request Origin header in Access-Control-Allow-Origin while also allowing credentials, and the CORS preflight handler set a session token on unauthenticated OPTIONS requests. Any website can make credentialed cross-origin requests using an authenticated administrator's browser session, and the preflight handler can bypass the authentication check.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-47824](https://tracker.security.nixos.org/suggestions/by-id/84537) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-47824))

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Path traversal in auth.del_token**
The auth.del_token runner joined the token directory with a caller-supplied token value without validating that the result stayed inside the token directory. An eauth user with permission to call auth.del_token can delete any file accessible to the Salt master process, including PKI keys and system configuration files.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-47799](https://tracker.security.nixos.org/suggestions/by-id/85034) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-47799))

**7.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Directory traversal in salt.utils.path.join**
salt.utils.path.join normalized path components but did not verify that the joined path stayed within the intended root, so relative traversal sequences could escape the cache root. A compromised or malicious Salt master can supply a crafted destination in a file-serving response that causes a minion to write attacker-controlled content to arbitrary paths with the privileges of the salt-minion process.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-47817](https://tracker.security.nixos.org/suggestions/by-id/85054) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-47817))

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**queue.process_runner runs queued jobs without re-checking permissions**
queue.insert_runner did not record who queued a job, and queue.process_runner ran queued jobs without checking the original requester's permissions. An eauth user with only queue.insert_runner permission can queue any runner function, which then runs with the master's full privileges.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-47796](https://tracker.security.nixos.org/suggestions/by-id/83945) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-47796))

**7.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Command injection in network.get_route, get_bufsize, and mod_bufsize**
network.get_route, network.get_bufsize, and network.mod_bufsize built shell commands by interpolating user-supplied arguments (ip, iface). An authenticated user with Salt master access or eauth permission for network.* functions can run arbitrary shell commands with the privileges of the salt-minion process.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-47811](https://tracker.security.nixos.org/suggestions/by-id/83953) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-47811))

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**salt-ssh ProxyCommand filter bypass**
The salt-ssh option filter that blocks ProxyCommand used a case-sensitive check, but OpenSSH treats option names case-insensitively. An eauth user with permission to use client: ssh can bypass the filter and run arbitrary commands on the Salt master during an SSH invocation.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-47820](https://tracker.security.nixos.org/suggestions/by-id/84232) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-47820))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Unbounded msgpack deserialization allows denial of service**
The Salt TCP transport created a msgpack unpacker with no size limits before any authentication took place. An unauthenticated attacker can open many concurrent connections and exhaust the master's memory, causing a denial of service.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-41865](https://tracker.security.nixos.org/suggestions/by-id/84224) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-41865))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Insufficient authorization on the salt-api event stream**
The salt-api event stream endpoints (/events and the websocket endpoints) only checked that an eauth token existed and had not expired, so any authenticated user could subscribe to the full master event bus regardless of their configured permissions. A low-privileged eauth user can read job results, minion return values, and other infrastructure details from the event bus.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-47805](https://tracker.security.nixos.org/suggestions/by-id/84453) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-47805))

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Path traversal in the cache runner**
The cache runner functions (store, fetch, list, flush) accepted caller-supplied bank and cachedir parameters with no path validation. An authenticated eauth user with any cache.* permission can read or forge eauth token data and delete arbitrary directories as the master process.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-41868](https://tracker.security.nixos.org/suggestions/by-id/84501) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-41868))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Path traversal in the minionfs fileserver backend**
A request to the minionfs fileserver backend containing a double slash (for example salt://minionfs/<minion>//etc/shadow) was treated as an absolute path, which discarded the intended cache directory prefix. An authenticated minion can read arbitrary files from the master's filesystem.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-47806](https://tracker.security.nixos.org/suggestions/by-id/84512) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-47806))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Runner and wheel positional-argument ACLs not enforced**
The runner_check and wheel_check call sites in the master passed only keyword arguments to the ACL check, so positional-argument constraints in external_auth were never evaluated. An authenticated eauth user subject to argument-level runner or wheel ACLs can bypass those restrictions.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-47808](https://tracker.security.nixos.org/suggestions/by-id/84875) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-47808))

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**wheel.key.gen_keys writes outside pki_dir**
wheel.key.gen_keys accepted a caller-supplied keydir with no validation that the resulting path stayed within the master's pki_dir. An authenticated eauth user with permission to call wheel.key.gen_keys can write RSA key files to arbitrary locations writable by the master process.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-47804](https://tracker.security.nixos.org/suggestions/by-id/85173) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-47804))

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**peer_run does not enforce argument-level ACLs**
peer_run validated only the minion identity and function name. It did not restrict the arguments passed to the runner, and function names were matched by prefix. A minion authorized for one runner function can call other functions in the same runner with arbitrary arguments, which can lead to remote code execution on the master.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-47797](https://tracker.security.nixos.org/suggestions/by-id/85187) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-47797))

**7.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Command injection in rpm_lowpkg.diff**
rpm_lowpkg.diff interpolated the package_path and path parameters directly into a shell command without sanitization. An authenticated user with Salt master access or eauth permission for rpm_lowpkg.diff can run arbitrary shell commands with the privileges of the salt-minion process.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-41867](https://tracker.security.nixos.org/suggestions/by-id/84652) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-41867))

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**clean_path symlink bypass and virtualenv code injection**
clean_path() normalized paths before resolving symlinks, which let a symlink survive and bypass the directory boundary check. virtualenv.get_distribution_path() guarded its distribution parameter with a keyword blocklist that could be bypassed. An authenticated eauth user with permission to call virtualenv functions can inject and execute arbitrary Python code as the salt-minion process user.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-59384](https://tracker.security.nixos.org/suggestions/by-id/85001) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-59384))

**8.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Arbitrary code execution through __context__ pickling**
During parallel state execution, the state compiler pickled the __context__ dictionary without validation. Objects with malicious __reduce__ or __getstate__ methods could execute code when pickled. An authenticated attacker who can inject objects into __context__ through state files or custom modules can execute arbitrary code on a Salt master or minion.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-47815](https://tracker.security.nixos.org/suggestions/by-id/84071) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-47815))

**8.8 HIGH** | CVSS:3.1/AV:A/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**SSDP master discovery accepts an unverified master**
When SSDP master discovery is enabled, a minion accepted the first responder on the local network as its master without a mandatory fingerprint check. An attacker on the same network can pose as the master and gain command execution on the minion without any Salt credentials.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-47798](https://tracker.security.nixos.org/suggestions/by-id/84282) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-47798))

**8.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**World-listable eauth token directory exposes bearer tokens**
The eauth token directory was created world-listable (mode 0755). Each token file is named with the bearer token value, so the directory listing exposes valid tokens. Any local user on the Salt master can enumerate valid eauth tokens and use them to authenticate to the Salt API with the permissions of the token's original owner.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## [CVE-2026-47854](https://tracker.security.nixos.org/suggestions/by-id/84341) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-47854))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Symlink-following local privilege escalation in ssh.set_auth_key**
ssh.set_auth_key followed symlinks when writing a user's authorized_keys file and then changed ownership of the target. An unprivileged local user on a managed minion can plant a symlink so that the root-running minion creates a file at an arbitrary location owned by that user, leading to local privilege escalation.

### References

- https://saltproject.io/blog/advisory-3006-31-3007-18-3008-6 (`vendor-advisory`)

## Affected packages

- `salt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+salt+in%3Atitle))
  - 3008.5@master
  - 3007.13@release-26.05
  - 3008.5@release-26.11

## Affected package maintainers

@Flakebi

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599318
