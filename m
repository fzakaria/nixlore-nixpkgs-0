From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rclone: security issues < 1.75.1
Date: Fri, 11 Sep 2026 15:16:34 +0000
Message-ID: <562322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562322
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2562)

## [CVE-2026-88045](https://nvd.nist.gov/vuln/detail/CVE-2026-88045)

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

**rclone: S3 multipart declared-length memory exhaustion**
rclone is a command-line program to sync files and directories to and from different cloud storage providers. From 1.75.0 until 1.75.1, the serve S3 streamed multipart path in cmd/serve/s3/multipart.go passes attacker-controlled contentLength to multipart.NewRW().Reserve before reading request-body bytes. waitForTurn admits the current part and one oversized part when the buffer is empty despite --multipart-streaming-buffer-limit, and lib/pool allocates 1 MiB pages according to Content-Length or X-Amz-Decoded-Content-Length. A network client can retain or multiply these reservations without sending the declared body, exhausting process or host memory or permanently blocking request handlers. Anonymous S3 deployments require no credentials, while deployments using auth_key require an accepted S3 key. This issue is fixed in version 1.75.1.

### References

- [https://github.com/rclone/rclone/security/advisories/GHSA-2p48-j3qc-rx9f](https://github.com/rclone/rclone/security/advisories/GHSA-2p48-j3qc-rx9f) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/rclone/rclone/issues/9616](https://github.com/rclone/rclone/issues/9616) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/commit/7c1dfd99f3e6a22fcefd8686cc478226a15e63a1](https://github.com/rclone/rclone/commit/7c1dfd99f3e6a22fcefd8686cc478226a15e63a1) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/commit/ab1f458013aaf6356e4bdeca61f7cb9139f8eb86](https://github.com/rclone/rclone/commit/ab1f458013aaf6356e4bdeca61f7cb9139f8eb86) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/releases/tag/v1.75.1](https://github.com/rclone/rclone/releases/tag/v1.75.1) (`x_refsource_MISC`)

### Affected packages

- `rclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable

## [CVE-2026-88044](https://nvd.nist.gov/vuln/detail/CVE-2026-88044)

**9.1 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**rclone: RC per-server auth-proxy bypass**
rclone is a command-line program to sync files and directories to and from different cloud storage providers. From 1.70.0 until 1.75.1, the serve/start RC interface accepts per-server proxyOpt.AuthProxy settings, and the FTP and S3 constructors in cmd/serve/ftp/ftp.go and cmd/serve/s3/server.go incorrectly check the process-global proxy.Opt.AuthProxy value instead. When the global value is empty, the request-local authentication proxy is ignored: FTP falls back to the fixed filesystem with username anonymous and any password, while S3 with AuthKey serves the fixed RC fs rather than the backend selected by the proxy. The dedicated command-line servers that configure the global option are not affected. This issue is fixed in version 1.75.1.

### References

- [https://github.com/rclone/rclone/security/advisories/GHSA-p569-5gjg-9cmj](https://github.com/rclone/rclone/security/advisories/GHSA-p569-5gjg-9cmj) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/rclone/rclone/commit/739403963abf6f58003c2becd5f7c4ad0d644153](https://github.com/rclone/rclone/commit/739403963abf6f58003c2becd5f7c4ad0d644153) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/releases/tag/v1.75.1](https://github.com/rclone/rclone/releases/tag/v1.75.1) (`x_refsource_MISC`)

### Affected packages

- `rclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable

## [CVE-2026-88018](https://nvd.nist.gov/vuln/detail/CVE-2026-88018)

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**rclone serve s3: --auth-proxy without --auth-key authenticates nobody - full SigV4 signature bypass**
rclone is a command-line program to sync files and directories to and from different cloud storage providers. Prior to 1.75.1, rclone serve s3 configured with --auth-proxy but without --auth-key allows authPairMiddleware to register any client-chosen accessKeyID with an empty ws.s3Secret. gofakes3 then verifies the request’s SigV4 signature against that same empty secret, while Server.auth passes the access key identifier as both the user and authentication value to the proxy without an independent per-identity secret. An unauthenticated network attacker can therefore choose an arbitrary access key, sign with an empty secret, and reach whatever backend the auth-proxy script resolves for that identity. This issue is fixed in version 1.75.1.

### References

- [https://github.com/rclone/rclone/security/advisories/GHSA-xwwr-4h3p-r22c](https://github.com/rclone/rclone/security/advisories/GHSA-xwwr-4h3p-r22c) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/rclone/rclone/commit/90595f34f27f569be6b27c57fe5ab65057d323bd](https://github.com/rclone/rclone/commit/90595f34f27f569be6b27c57fe5ab65057d323bd) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/releases/tag/v1.75.1](https://github.com/rclone/rclone/releases/tag/v1.75.1) (`x_refsource_MISC`)

### Affected packages

- `rclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable

## [CVE-2026-88016](https://nvd.nist.gov/vuln/detail/CVE-2026-88016)

**7.1 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:R/S:C/C:L/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**rclone: Directory metadata (chmod/chown/chtimes) applied through a planted symlink in rclone local --links escapes the destination**
rclone is a command-line program to sync files and directories to and from different cloud storage providers. Prior to 1.75.1, when backend/local runs with --links, a source .rclonelink object can plant a symlink in the destination and later directory metadata is applied through that path. MkdirMetadata, writeMetadataToFile, and setTimes operate when Directory.translatedLink=false, so os.Chown, os.Chmod, os.Chtimes, and birth-time handling can bypass os.Root confinement and follow the symlink. An attacker controlling source contents can therefore apply selected ownership, permissions, modification times, or birth times to a file or directory outside the destination, with --metadata required for chmod and chown while modification time is applied by the normal directory workflow. This issue is fixed in version 1.75.1.

### References

- [https://github.com/rclone/rclone/security/advisories/GHSA-f8g7-2xjc-7mfh](https://github.com/rclone/rclone/security/advisories/GHSA-f8g7-2xjc-7mfh) (`x_refsource_CONFIRM`)
- [https://github.com/rclone/rclone/commit/17b0c03338a857bcb0a68d2d4c82ddbdec3f7893](https://github.com/rclone/rclone/commit/17b0c03338a857bcb0a68d2d4c82ddbdec3f7893) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/commit/a7ab39d3d1958afa1446982c1dc4e4a73a887e3e](https://github.com/rclone/rclone/commit/a7ab39d3d1958afa1446982c1dc4e4a73a887e3e) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/releases/tag/v1.75.1](https://github.com/rclone/rclone/releases/tag/v1.75.1) (`x_refsource_MISC`)

### Affected packages

- `rclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable

## [CVE-2026-88014](https://nvd.nist.gov/vuln/detail/CVE-2026-88014)

**6.3 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:C/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**rclone archive/zip: Zip Slip via unsanitized zip entry names lets a malicious archive escape its own namespace**
rclone is a command-line program to sync files and directories to and from different cloud storage providers. From 1.72.0 until 1.75.1, the archive ZIP backend method (*Fs).readZip in backend/archive/zip/zip.go accepts archive/zip.File.Name values from an untrusted central directory and exposes cleaned entry names without ensuring that they remain inside the archive namespace. Entries such as ../../etc/cron.d/evil can survive path.Clean and become Object.Remote() values that fs/sync and fs/operations use as destination-relative paths, allowing rclone copy or sync to write outside the selected destination on backends that do not independently confine the path. The non-empty root check also used strings.HasPrefix without a path boundary, so root foo could incorrectly include sibling foobar entries. This issue is fixed in version 1.75.1.

### References

- [https://github.com/rclone/rclone/security/advisories/GHSA-66hp-wgxq-6f5q](https://github.com/rclone/rclone/security/advisories/GHSA-66hp-wgxq-6f5q) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/rclone/rclone/commit/5dae3adbf571a6cd9ba501eb47397a7e871e1ae0](https://github.com/rclone/rclone/commit/5dae3adbf571a6cd9ba501eb47397a7e871e1ae0) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/commit/6507e13d5a83789f500af96d7188c302c9d74d98](https://github.com/rclone/rclone/commit/6507e13d5a83789f500af96d7188c302c9d74d98) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/releases/tag/v1.75.1](https://github.com/rclone/rclone/releases/tag/v1.75.1) (`x_refsource_MISC`)

### Affected packages

- `rclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable

## [CVE-2026-88017](https://nvd.nist.gov/vuln/detail/CVE-2026-88017)

**7.3 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**rclone: FTP cross-session auth-proxy backend confusion**
rclone is a command-line program to sync files and directories to and from different cloud storage providers. From 1.64.0 until 1.75.1, the FTP auth-proxy driver in cmd/serve/ftp/ftp.go stores one obscured password per username in the server-wide userPass map[string]string instead of binding the credential or VFS to the authenticated session. If two accepted credentials use the same username but resolve to different proxy backends, a later CheckPasswd login overwrites userPass[user], and subsequent getVFS operations on the first session are reauthorized with the later password. The first session can then read, create, overwrite, rename, or delete objects using the second credential’s backend authority. Exploitation requires the later same-username login to occur while the first session remains open. This issue is fixed in version 1.75.1.

### References

- [https://github.com/rclone/rclone/security/advisories/GHSA-c476-6w5q-jw77](https://github.com/rclone/rclone/security/advisories/GHSA-c476-6w5q-jw77) (`x_refsource_CONFIRM`)
- [https://github.com/rclone/rclone/commit/c6af0b57c2b4af848bc968c2b407354476184b99](https://github.com/rclone/rclone/commit/c6af0b57c2b4af848bc968c2b407354476184b99) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/releases/tag/v1.75.1](https://github.com/rclone/rclone/releases/tag/v1.75.1) (`x_refsource_MISC`)

### Affected packages

- `rclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable

## [CVE-2026-88015](https://nvd.nist.gov/vuln/detail/CVE-2026-88015)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**rclone local: crafted Range request against a translated symlink panics (DoS)**
rclone is a command-line program to sync files and directories to and from different cloud storage providers. Prior to 1.75.1, backend/local with --links or links=true exposes symlink targets as .rclonelink objects, and fs.RangeOption.Decode can pass an unchecked positive Range start through Object.Open and openTranslatedLink. The function slices the target string as linkdst[offset:], so a Range start larger than the target length causes a deterministic slice-bounds panic when lib/http/serve exposes the object through HTTP or WebDAV. Go net/http normally recovers the panic per connection, causing request-level denial of service rather than terminating the entire process. This issue is fixed in version 1.75.1.

### References

- [https://github.com/rclone/rclone/security/advisories/GHSA-p6m2-r3w9-mpxw](https://github.com/rclone/rclone/security/advisories/GHSA-p6m2-r3w9-mpxw) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/rclone/rclone/commit/28bf49d66f94acc3f4f7f318504a706686281af9](https://github.com/rclone/rclone/commit/28bf49d66f94acc3f4f7f318504a706686281af9) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/releases/tag/v1.75.1](https://github.com/rclone/rclone/releases/tag/v1.75.1) (`x_refsource_MISC`)

### Affected packages

- `rclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable

## [CVE-2026-88013](https://nvd.nist.gov/vuln/detail/CVE-2026-88013)

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**rclone: http backend forwards custom/auth headers to a different host on redirect**
rclone is a command-line program to sync files and directories to and from different cloud storage providers. From 1.49.0 until 1.75.1, the HTTP backend attaches headers configured through --http-headers or headers= to requests in backend/http/http.go, while its fshttp.NewClient client follows redirects without a backend-specific http.Client.CheckRedirect policy. A configured remote that redirects to another host can therefore cause custom secrets such as X-Api-Key to be resent to that untrusted destination, and a same-host HTTPS-to-HTTP redirect can expose Authorization or Cookie headers in cleartext. Listing, stat, download, mount, and serve operations can trigger the leak during normal use. This issue is fixed in version 1.75.1.

### References

- [https://github.com/rclone/rclone/security/advisories/GHSA-486v-q2wf-fp2r](https://github.com/rclone/rclone/security/advisories/GHSA-486v-q2wf-fp2r) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/rclone/rclone/commit/22859b7e696cea3c563c6ba04c6b7f91f74456b4](https://github.com/rclone/rclone/commit/22859b7e696cea3c563c6ba04c6b7f91f74456b4) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/commit/79fbc0842f74e02cb84f0e3e7261d169983c8831](https://github.com/rclone/rclone/commit/79fbc0842f74e02cb84f0e3e7261d169983c8831) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/commit/925fb4fb21eb25e75cd1b64fdd17ded857784bfc](https://github.com/rclone/rclone/commit/925fb4fb21eb25e75cd1b64fdd17ded857784bfc) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/releases/tag/v1.75.1](https://github.com/rclone/rclone/releases/tag/v1.75.1) (`x_refsource_MISC`)

### Affected packages

- `rclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable

## [CVE-2026-88046](https://nvd.nist.gov/vuln/detail/CVE-2026-88046)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**rclone: source object names can escape the configured root on upload**
rclone is a command-line program to sync files and directories to and from different cloud storage providers. Prior to 1.75.1, rclone core does not reject parent-directory segments in source Object.Remote() values before fs/list, fs/walk, fs/sync, and fs/operations pass those values to destination backends. A flat-keyspace source object store populated with native non-rclone tooling can contain a raw .. key segment, and affected b2, swift, qingstor, oracleobjectstorage, internetarchive, smb, storj, sftp, webdav, ftp, filelu, shade, and sia destinations use path.Join(root, remote) before EncodeDot can neutralize the segment. A copy or upload can therefore escape the configured root into another bucket, share, or path reachable by the victim credential, with sftp and smb potentially reaching other filesystem or share locations under the same login authority. This issue is fixed in version 1.75.1.

### References

- [https://github.com/rclone/rclone/security/advisories/GHSA-38xv-hf3p-h7mq](https://github.com/rclone/rclone/security/advisories/GHSA-38xv-hf3p-h7mq) (`x_refsource_CONFIRM`)
- [https://github.com/rclone/rclone/commit/57842c5ee4e1407eda06a414a36510cce2db4252](https://github.com/rclone/rclone/commit/57842c5ee4e1407eda06a414a36510cce2db4252) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/releases/tag/v1.75.1](https://github.com/rclone/rclone/releases/tag/v1.75.1) (`x_refsource_MISC`)

### Affected packages

- `rclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562322
