From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiple Envoy security vulnerabilities (<1.36.10, <1.37.6, <1.38.4, <1.39.1)
Date: Tue, 22 Sep 2026 03:12:09 +0000
Message-ID: <565708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565708
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2697)

## [CVE-2026-73551](https://nvd.nist.gov/vuln/detail/CVE-2026-73551)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Envoy: Path normalization does not handle dot and dotdot segments with parameters**
Envoy is an open source edge and service proxy designed for cloud-native applications. Prior to 1.36.10, 1.37.6, 1.38.4, and 1.39.1, Envoy's URL normalization does not recognize dot and dotdot path segments when they carry semicolon parameters. A request such as /user/..;foo=bar/admin is therefore not canonicalized to /admin even when path normalization is enabled. If an upstream interprets the segment according to RFC 3986 while Envoy applies routing or RBAC to the uncollapsed path, a remote client can cause path confusion and bypass path-based security policy. The relevant scope boundary is that the security consequence depends on a downstream/upstream path interpretation mismatch or a path-based Envoy decision. This issue is fixed in versions 1.36.10, 1.37.6, 1.38.4, and 1.39.1.

### References

- [https://github.com/envoyproxy/envoy/security/advisories/GHSA-2w8w-rfw7-8gg4](https://github.com/envoyproxy/envoy/security/advisories/GHSA-2w8w-rfw7-8gg4) (`x_refsource_CONFIRM`)
- [https://github.com/envoyproxy/envoy/commit/28b6d60a6d96edeece121cac5be701eb46cc7f24](https://github.com/envoyproxy/envoy/commit/28b6d60a6d96edeece121cac5be701eb46cc7f24) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/d40a68b0a30a003c4e0a9fd3af637f828b52c37b](https://github.com/envoyproxy/envoy/commit/d40a68b0a30a003c4e0a9fd3af637f828b52c37b) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/e9d6c329f9a3ff19432bf39b60c601df7e3eda33](https://github.com/envoyproxy/envoy/commit/e9d6c329f9a3ff19432bf39b60c601df7e3eda33) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/f74d1107c4f5c9679b66f7a03a6c5b75ddde1989](https://github.com/envoyproxy/envoy/commit/f74d1107c4f5c9679b66f7a03a6c5b75ddde1989) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.36.10](https://github.com/envoyproxy/envoy/releases/tag/v1.36.10) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.37.6](https://github.com/envoyproxy/envoy/releases/tag/v1.37.6) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.38.4](https://github.com/envoyproxy/envoy/releases/tag/v1.38.4) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.39.1](https://github.com/envoyproxy/envoy/releases/tag/v1.39.1) (`x_refsource_MISC`)

### Affected packages

- `envoy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy+in%3Atitle+-%3E+in%3Atitle))
- `envoy-bin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy-bin+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @lukegb, @charludo

## [CVE-2026-73547](https://nvd.nist.gov/vuln/detail/CVE-2026-73547)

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

**Envoy ext_authz: request `:path` pseudoheader dereferenced w/o null check**
Envoy is an open source edge and service proxy designed for cloud-native applications. Prior to 1.36.10, 1.37.6, 1.38.4, and 1.39.1, Envoy's ext_authz filter assumes that a request contains a :path pseudoheader when applying query_parameters_to_set or query_parameters_to_remove from an authorization response. A path-less CONNECT request makes request_headers_->Path() return null, and Filter::onComplete dereferences that pointer while parsing the query string. An unauthenticated downstream client can crash the Envoy process when the filter and authorization response use query-parameter mutation. The relevant scope boundary is that the deployment must accept path-less CONNECT and configure ext_authz query-parameter mutation. This issue is fixed in versions 1.36.10, 1.37.6, 1.38.4, and 1.39.1.

### References

- [https://github.com/envoyproxy/envoy/security/advisories/GHSA-87ph-jqwm-pg6r](https://github.com/envoyproxy/envoy/security/advisories/GHSA-87ph-jqwm-pg6r) (`x_refsource_CONFIRM`)
- [https://github.com/envoyproxy/envoy/commit/064af2e61d0d1c421490d9e3e6e643c5d117ffe4](https://github.com/envoyproxy/envoy/commit/064af2e61d0d1c421490d9e3e6e643c5d117ffe4) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/5f3b8e9b2b8a787a63202d35bb38820f3e9271fe](https://github.com/envoyproxy/envoy/commit/5f3b8e9b2b8a787a63202d35bb38820f3e9271fe) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/838f8ffd9d7b5217682a22ee33470d4c7afb7e98](https://github.com/envoyproxy/envoy/commit/838f8ffd9d7b5217682a22ee33470d4c7afb7e98) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/c3170d7c747e51bb8254378ea89afc03d3e71929](https://github.com/envoyproxy/envoy/commit/c3170d7c747e51bb8254378ea89afc03d3e71929) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.36.10](https://github.com/envoyproxy/envoy/releases/tag/v1.36.10) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.37.6](https://github.com/envoyproxy/envoy/releases/tag/v1.37.6) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.38.4](https://github.com/envoyproxy/envoy/releases/tag/v1.38.4) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.39.1](https://github.com/envoyproxy/envoy/releases/tag/v1.39.1) (`x_refsource_MISC`)

### Affected packages

- `envoy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy+in%3Atitle+-%3E+in%3Atitle))
- `envoy-bin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy-bin+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @lukegb, @charludo

## [CVE-2026-73552](https://nvd.nist.gov/vuln/detail/CVE-2026-73552)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Envoy: HTTP RBAC safe_regex can fail open on RFC-valid obs-text header values**
Envoy is an open source edge and service proxy designed for cloud-native applications. Prior to 1.36.10, 1.37.6, 1.38.4, and 1.39.1, Envoy HTTP RBAC accepts RFC-valid opaque header bytes but evaluates safe_regex values with RE2's UTF-8 subject semantics. A downstream client can preserve a prohibited marker and add an unrelated obs-text octet, causing RE2::FullMatch to return false and a negative RBAC policy to treat the invalid subject as an ordinary no-match. A byte-oriented route matcher can still observe the marker, allowing the request to reach a route intended to be denied. The relevant scope boundary is that plain positive ALLOW regexes normally fail closed, and exact, prefix, suffix, and contains matchers are not shown to have this subject-domain failure. This issue is fixed in versions 1.36.10, 1.37.6, 1.38.4, and 1.39.1.

### References

- [https://github.com/envoyproxy/envoy/security/advisories/GHSA-23xh-2qxr-3xv8](https://github.com/envoyproxy/envoy/security/advisories/GHSA-23xh-2qxr-3xv8) (`x_refsource_CONFIRM`)
- [https://github.com/envoyproxy/envoy/commit/5650cb9770d4420ec2bcbed8b90be06f564ecc07](https://github.com/envoyproxy/envoy/commit/5650cb9770d4420ec2bcbed8b90be06f564ecc07) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/7d1dee5dda66434d84437cc5c85153aa03955e26](https://github.com/envoyproxy/envoy/commit/7d1dee5dda66434d84437cc5c85153aa03955e26) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/c2b9a19dc081f03be6a9b4ca932673e5e7a33d18](https://github.com/envoyproxy/envoy/commit/c2b9a19dc081f03be6a9b4ca932673e5e7a33d18) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/f3726765f3a12ddc76dcb52c0b79bec3d95ced1c](https://github.com/envoyproxy/envoy/commit/f3726765f3a12ddc76dcb52c0b79bec3d95ced1c) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.36.10](https://github.com/envoyproxy/envoy/releases/tag/v1.36.10) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.37.6](https://github.com/envoyproxy/envoy/releases/tag/v1.37.6) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.38.4](https://github.com/envoyproxy/envoy/releases/tag/v1.38.4) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.39.1](https://github.com/envoyproxy/envoy/releases/tag/v1.39.1) (`x_refsource_MISC`)

### Affected packages

- `envoy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy+in%3Atitle+-%3E+in%3Atitle))
- `envoy-bin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy-bin+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @lukegb, @charludo

## [CVE-2026-73513](https://nvd.nist.gov/vuln/detail/CVE-2026-73513)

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

**Envoy: oghttp2 upstream trailers incorrect handling**
Envoy is an open source edge and service proxy designed for cloud-native applications. Prior to 1.36.10, 1.37.6, 1.38.4, and 1.39.1, Envoy's optional oghttp2 upstream HTTP/2 codec accepts a response trailer HEADERS frame without END_STREAM. Envoy completes and deferred-deletes the ActiveRequest while oghttp2 keeps the stream open, leaving ClientStreamImpl with a dangling response_decoder_ reference. A later frame on the stream can dispatch through the freed object and crash the process. The relevant scope boundary is that the default nghttp2 codec rejects the malformed trailers, and the trigger is upstream-only with oghttp2 enabled. This issue is fixed in versions 1.36.10, 1.37.6, 1.38.4, and 1.39.1.

### References

- [https://github.com/envoyproxy/envoy/security/advisories/GHSA-jjmm-fw8p-crpw](https://github.com/envoyproxy/envoy/security/advisories/GHSA-jjmm-fw8p-crpw) (`x_refsource_CONFIRM`)
- [https://github.com/envoyproxy/envoy/commit/0d33268d7d8cdc5c8ffef462e0cceefa56156b72](https://github.com/envoyproxy/envoy/commit/0d33268d7d8cdc5c8ffef462e0cceefa56156b72) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/3df69eeee220d6a4088cfdd3be79b55e2e6d3514](https://github.com/envoyproxy/envoy/commit/3df69eeee220d6a4088cfdd3be79b55e2e6d3514) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/c4610b6c85d72ed01e014c2a1aba2934a2b774e9](https://github.com/envoyproxy/envoy/commit/c4610b6c85d72ed01e014c2a1aba2934a2b774e9) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/e6963c6b64cd62aa8e078ef17c76052b6e33e82b](https://github.com/envoyproxy/envoy/commit/e6963c6b64cd62aa8e078ef17c76052b6e33e82b) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.37.6](https://github.com/envoyproxy/envoy/releases/tag/v1.37.6) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.38.4](https://github.com/envoyproxy/envoy/releases/tag/v1.38.4) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.39.1](https://github.com/envoyproxy/envoy/releases/tag/v1.39.1) (`x_refsource_MISC`)

### Affected packages

- `envoy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy+in%3Atitle+-%3E+in%3Atitle))
- `envoy-bin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy-bin+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @lukegb, @charludo

## [CVE-2026-73549](https://nvd.nist.gov/vuln/detail/CVE-2026-73549)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Envoy - Incomplete fix for CVE-2026-26310: copyInternetAddressAndPort crashes on scoped IPv6 addresses in ORIGINAL_DST clusters**
Envoy is an open source edge and service proxy designed for cloud-native applications. Prior to 1.36.10, 1.37.6, 1.38.4, and 1.39.1, Envoy's Utility::copyInternetAddressAndPort and QUIC client-address paths reconstruct scoped IPv6 addresses through addressAsString and Ipv6Instance. The string includes a percent scope identifier that inet_pton cannot parse, causing an exception or abort. Kernel-provided scoped IPv6 destinations in ORIGINAL_DST transparent-proxy deployments, and affected QUIC connection paths, can therefore terminate the process. The relevant scope boundary is that the HTTP use_http_header override rejects scoped addresses earlier; the advisory's crash path requires a kernel-provided original destination or the affected QUIC path. This issue is fixed in versions 1.36.10, 1.37.6, 1.38.4, and 1.39.1.

### References

- [https://github.com/envoyproxy/envoy/security/advisories/GHSA-jp5f-qr64-c9vw](https://github.com/envoyproxy/envoy/security/advisories/GHSA-jp5f-qr64-c9vw) (`x_refsource_CONFIRM`)
- [https://github.com/envoyproxy/envoy/commit/109e5a5b08ad10d99074cefd55a747a16ee64da7](https://github.com/envoyproxy/envoy/commit/109e5a5b08ad10d99074cefd55a747a16ee64da7) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/59b1744a6cb62746db418ac06fc5e359fd25fdb7](https://github.com/envoyproxy/envoy/commit/59b1744a6cb62746db418ac06fc5e359fd25fdb7) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/6e39f4c94deff7a60d382c2d95883e0ea49ff691](https://github.com/envoyproxy/envoy/commit/6e39f4c94deff7a60d382c2d95883e0ea49ff691) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/ab2dca2d65b079768230a7c3d825afeefa330215](https://github.com/envoyproxy/envoy/commit/ab2dca2d65b079768230a7c3d825afeefa330215) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.36.10](https://github.com/envoyproxy/envoy/releases/tag/v1.36.10) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.37.6](https://github.com/envoyproxy/envoy/releases/tag/v1.37.6) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.38.4](https://github.com/envoyproxy/envoy/releases/tag/v1.38.4) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.39.1](https://github.com/envoyproxy/envoy/releases/tag/v1.39.1) (`x_refsource_MISC`)

### Affected packages

- `envoy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy+in%3Atitle+-%3E+in%3Atitle))
- `envoy-bin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy-bin+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @lukegb, @charludo

## [CVE-2026-73553](https://nvd.nist.gov/vuln/detail/CVE-2026-73553)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:C/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Envoy: RBAC Authorization Bypass via Path Parameters**
Envoy is an open source edge and service proxy designed for cloud-native applications. Prior to 1.36.10, 1.37.6, 1.38.4, and 1.39.1, When ignore_path_parameters_in_path_matching is enabled, Envoy's router strips the semicolon suffix before matching but the RBAC url_path matcher evaluates the raw path. A downstream request such as /admin;x can therefore miss a DENY rule for /admin while the router still selects the protected /admin backend. The inconsistent canonicalization allows an unauthenticated client to bypass path-based authorization. The relevant scope boundary is that the route option and a path-based RBAC rule must both be present, and the protected route must match after stripping. This issue is fixed in versions 1.36.10, 1.37.6, 1.38.4, and 1.39.1.

### References

- [https://github.com/envoyproxy/envoy/security/advisories/GHSA-77x5-xqjg-hprq](https://github.com/envoyproxy/envoy/security/advisories/GHSA-77x5-xqjg-hprq) (`x_refsource_CONFIRM`)
- [https://github.com/envoyproxy/envoy/commit/0be4a0302ea94a894e470817c2edfbd5ed90d273](https://github.com/envoyproxy/envoy/commit/0be4a0302ea94a894e470817c2edfbd5ed90d273) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/6a703a375a20e3bf98140ee5f5522c614adee7b6](https://github.com/envoyproxy/envoy/commit/6a703a375a20e3bf98140ee5f5522c614adee7b6) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/b6ec9b66cc33a415e2fa81a6fa8363cac4772dd1](https://github.com/envoyproxy/envoy/commit/b6ec9b66cc33a415e2fa81a6fa8363cac4772dd1) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/e6d5fe885409ebb335ed3934a167f0bcfea471f2](https://github.com/envoyproxy/envoy/commit/e6d5fe885409ebb335ed3934a167f0bcfea471f2) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.36.10](https://github.com/envoyproxy/envoy/releases/tag/v1.36.10) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.37.6](https://github.com/envoyproxy/envoy/releases/tag/v1.37.6) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.38.4](https://github.com/envoyproxy/envoy/releases/tag/v1.38.4) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.39.1](https://github.com/envoyproxy/envoy/releases/tag/v1.39.1) (`x_refsource_MISC`)

### Affected packages

- `envoy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy+in%3Atitle+-%3E+in%3Atitle))
- `envoy-bin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy-bin+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @lukegb, @charludo

## [CVE-2026-48521](https://nvd.nist.gov/vuln/detail/CVE-2026-48521)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Envoy: HTTP/3 connection pool selection null-derefs in ProdClusterManagerFactory::allocateConnPool when transport_socket_options is null**
Envoy is an open source edge and service proxy designed for cloud-native applications. Prior to 1.36.10, 1.37.6, 1.38.4, and 1.39.1, Envoy's ProdClusterManagerFactory::allocateConnPool dereferences transport_socket_options while selecting an HTTP/3 connection pool without first checking whether the pointer is null. LoadBalancerContext implementations used by synthetic, mirror, health-check, and async-client calls can return no transport-socket options. With auto_config and HTTP/3 enabled, routine traffic reaching one of those contexts can crash an Envoy worker. The relevant scope boundary is that the affected branch requires HTTP/3 in the protocol set and a context that supplies no transport-socket options. This issue is fixed in versions 1.36.10, 1.37.6, 1.38.4, and 1.39.1.

### References

- [https://github.com/envoyproxy/envoy/security/advisories/GHSA-5vff-j9p4-38j3](https://github.com/envoyproxy/envoy/security/advisories/GHSA-5vff-j9p4-38j3) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/envoyproxy/envoy/commit/8ef2da8527fcd17388b046c1add4fb47fb5d0868](https://github.com/envoyproxy/envoy/commit/8ef2da8527fcd17388b046c1add4fb47fb5d0868) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/cec4899acf03cf551f28611a5f32385648d95f96](https://github.com/envoyproxy/envoy/commit/cec4899acf03cf551f28611a5f32385648d95f96) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/e7b4839beef7f43594ce8e94c4563c80db04a8a7](https://github.com/envoyproxy/envoy/commit/e7b4839beef7f43594ce8e94c4563c80db04a8a7) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/f5436f44103fb14cb8ba42a8db0f54a06c98c45a](https://github.com/envoyproxy/envoy/commit/f5436f44103fb14cb8ba42a8db0f54a06c98c45a) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.36.10](https://github.com/envoyproxy/envoy/releases/tag/v1.36.10) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.37.6](https://github.com/envoyproxy/envoy/releases/tag/v1.37.6) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.38.4](https://github.com/envoyproxy/envoy/releases/tag/v1.38.4) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.39.1](https://github.com/envoyproxy/envoy/releases/tag/v1.39.1) (`x_refsource_MISC`)

### Affected packages

- `envoy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy+in%3Atitle+-%3E+in%3Atitle))
- `envoy-bin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy-bin+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @lukegb, @charludo

## [CVE-2026-73512](https://nvd.nist.gov/vuln/detail/CVE-2026-73512)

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

**Envoy: use-after-free in QUIC on internal redirects**
Envoy is an open source edge and service proxy designed for cloud-native applications. Prior to 1.36.10, 1.37.6, 1.38.4, and 1.39.1, Envoy's HttpDatagramHandler caches the current RequestDecoder when Capsule Protocol is enabled. Stream recreation, including an internal redirect, replaces the ActiveStream and updates EnvoyQuicServerStream but does not update the handler's cached pointer. A subsequent HTTP/3 datagram can call decodeData through the freed decoder, causing invalid virtual dispatch and a process crash. The relevant scope boundary is that hTTP/3 datagrams and Capsule Protocol must be enabled, and the request must enter a stream-recreation path such as an internal redirect. This issue is fixed in versions 1.36.10, 1.37.6, 1.38.4, and 1.39.1.

### References

- [https://github.com/envoyproxy/envoy/security/advisories/GHSA-r6j2-mrm5-72mg](https://github.com/envoyproxy/envoy/security/advisories/GHSA-r6j2-mrm5-72mg) (`x_refsource_CONFIRM`)
- [https://github.com/envoyproxy/envoy/commit/29dbaae4a9971011e2f1948acfaf383296e901ea](https://github.com/envoyproxy/envoy/commit/29dbaae4a9971011e2f1948acfaf383296e901ea) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/85495163fdc67364a5258bfe478c34a44f6428b4](https://github.com/envoyproxy/envoy/commit/85495163fdc67364a5258bfe478c34a44f6428b4) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/c0e46dabc3ac286bbe608e9274776555911aadb9](https://github.com/envoyproxy/envoy/commit/c0e46dabc3ac286bbe608e9274776555911aadb9) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/f2417eec2ff49abe243d484ded916fbc2faca38d](https://github.com/envoyproxy/envoy/commit/f2417eec2ff49abe243d484ded916fbc2faca38d) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.36.10](https://github.com/envoyproxy/envoy/releases/tag/v1.36.10) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.37.6](https://github.com/envoyproxy/envoy/releases/tag/v1.37.6) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.38.4](https://github.com/envoyproxy/envoy/releases/tag/v1.38.4) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.39.1](https://github.com/envoyproxy/envoy/releases/tag/v1.39.1) (`x_refsource_MISC`)

### Affected packages

- `envoy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy+in%3Atitle+-%3E+in%3Atitle))
- `envoy-bin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy-bin+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @lukegb, @charludo

## [CVE-2026-73548](https://nvd.nist.gov/vuln/detail/CVE-2026-73548)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Envoy: Cross-user response poisoning via a generic (non-WebSocket) HTTP upgrade on Envoy's shared backend pool**
Envoy is an open source edge and service proxy designed for cloud-native applications. Prior to 1.36.10, 1.37.6, 1.38.4, and 1.39.1, Envoy forwards data for a configured non-WebSocket HTTP upgrade before the upstream accepts the upgrade. An unauthenticated HTTP/2 client can place a complete HTTP/1.1 request in extended CONNECT data; Envoy downgrades the request, writes the data unframed to a keep-alive HTTP/1.1 upstream, and returns the socket to the shared pool while the smuggled response remains queued. A different downstream client can then receive the attacker's response. The relevant scope boundary is that webSocket upgrades, plain CONNECT, disabled backend keep-alive, per-downstream pools, and max_requests_per_connection set to 1 are not affected by the demonstrated path. This issue is fixed in versions 1.36.10, 1.37.6, 1.38.4, and 1.39.1.

### References

- [https://github.com/envoyproxy/envoy/security/advisories/GHSA-3vhp-c83q-jqc2](https://github.com/envoyproxy/envoy/security/advisories/GHSA-3vhp-c83q-jqc2) (`x_refsource_CONFIRM`)
- [https://github.com/envoyproxy/envoy/commit/309855626966cff176155c821043ed3b44671361](https://github.com/envoyproxy/envoy/commit/309855626966cff176155c821043ed3b44671361) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/3c7998545a9c9fb3933a4bc1907d92f0e752bc2b](https://github.com/envoyproxy/envoy/commit/3c7998545a9c9fb3933a4bc1907d92f0e752bc2b) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/4633b8cce3d15b8734eefe232e30c12b0140b91c](https://github.com/envoyproxy/envoy/commit/4633b8cce3d15b8734eefe232e30c12b0140b91c) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/bd6711f2617658e28dfa3df3dace6bfe3cfc0766](https://github.com/envoyproxy/envoy/commit/bd6711f2617658e28dfa3df3dace6bfe3cfc0766) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.36.10](https://github.com/envoyproxy/envoy/releases/tag/v1.36.10) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.37.6](https://github.com/envoyproxy/envoy/releases/tag/v1.37.6) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.38.4](https://github.com/envoyproxy/envoy/releases/tag/v1.38.4) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.39.1](https://github.com/envoyproxy/envoy/releases/tag/v1.39.1) (`x_refsource_MISC`)

### Affected packages

- `envoy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy+in%3Atitle+-%3E+in%3Atitle))
- `envoy-bin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy-bin+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @lukegb, @charludo

## [CVE-2026-73511](https://nvd.nist.gov/vuln/detail/CVE-2026-73511)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Envoy: Potential path-matching/authentication bypass when using Envoy in combination with a backend stripping per-segment path (matrix) parameters (e.g. Apache Tomcat)**
Envoy is an open source edge and service proxy designed for cloud-native applications. Prior to 1.36.10, 1.37.6, 1.38.4, and 1.39.1, Envoy normally matches the raw request path, while servlet backends such as Apache Tomcat strip semicolon matrix parameters from each path segment before resolving the resource. Envoy's ignore_path_parameters_in_path_matching option instead truncates at the first semicolon and still does not match per-segment backend behavior. A remote client can use a parameterized protected segment, or a parameter on an earlier segment, to make Envoy select an unprotected fallback while the backend resolves the protected resource. The relevant scope boundary is that the bypass requires both a path-based Envoy decision and a backend that strips semicolon parameters per segment. This issue is fixed in versions 1.36.10, 1.37.6, 1.38.4, and 1.39.1.

### References

- [https://github.com/envoyproxy/envoy/security/advisories/GHSA-m745-gh6x-349x](https://github.com/envoyproxy/envoy/security/advisories/GHSA-m745-gh6x-349x) (`x_refsource_CONFIRM`)
- [https://github.com/envoyproxy/envoy/commit/26d5](https://github.com/envoyproxy/envoy/commit/26d5) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/50f7bfa48dccfee339822e9846b2b8053e07d325](https://github.com/envoyproxy/envoy/commit/50f7bfa48dccfee339822e9846b2b8053e07d325) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/b205d1f4982e14ce5693ba94ef84d37e7155e050](https://github.com/envoyproxy/envoy/commit/b205d1f4982e14ce5693ba94ef84d37e7155e050) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/fcb663752c7055257f5dcc8b6ce6c7c905ebb1ff](https://github.com/envoyproxy/envoy/commit/fcb663752c7055257f5dcc8b6ce6c7c905ebb1ff) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.36.10](https://github.com/envoyproxy/envoy/releases/tag/v1.36.10) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.37.6](https://github.com/envoyproxy/envoy/releases/tag/v1.37.6) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.38.4](https://github.com/envoyproxy/envoy/releases/tag/v1.38.4) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.39.1](https://github.com/envoyproxy/envoy/releases/tag/v1.39.1) (`x_refsource_MISC`)

### Affected packages

- `envoy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy+in%3Atitle+-%3E+in%3Atitle))
- `envoy-bin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy-bin+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @lukegb, @charludo

## [CVE-2026-50572](https://nvd.nist.gov/vuln/detail/CVE-2026-50572)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Envoy: ext_authz - RawHttpClientImpl onSuccess 0x0 segfault**
Envoy is an open source edge and service proxy designed for cloud-native applications. Prior to 1.36.10, 1.37.6, 1.38.4, and 1.39.1, Envoy's HTTP external-authorization client can retain a stale request callback after a request is rejected. When RawHttpClientImpl::onSuccess later processes the authorization response, it can invoke callbacks_ after the callback owner has been destroyed, causing a use-after-free and process crash under production traffic. The relevant scope boundary is that the vulnerable path uses the HTTP ext_authz client; the advisory does not establish the same trigger for unrelated filters. This issue is fixed in versions 1.36.10, 1.37.6, 1.38.4, and 1.39.1.

### References

- [https://github.com/envoyproxy/envoy/security/advisories/GHSA-q8wp-gf7q-m8cv](https://github.com/envoyproxy/envoy/security/advisories/GHSA-q8wp-gf7q-m8cv) (`x_refsource_CONFIRM`)
- [https://github.com/envoyproxy/envoy/commit/8dacef38337aeffd62866b5c5910104b63b33db8](https://github.com/envoyproxy/envoy/commit/8dacef38337aeffd62866b5c5910104b63b33db8) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/a49085623654e27e9ad6298928557644b849d7ce](https://github.com/envoyproxy/envoy/commit/a49085623654e27e9ad6298928557644b849d7ce) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/c1b29534a294cb0999e99e1fe0de000310165f03](https://github.com/envoyproxy/envoy/commit/c1b29534a294cb0999e99e1fe0de000310165f03) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/c524571ffad517ba650d9563f85afa89194e2cfb](https://github.com/envoyproxy/envoy/commit/c524571ffad517ba650d9563f85afa89194e2cfb) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.36.10](https://github.com/envoyproxy/envoy/releases/tag/v1.36.10) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.37.6](https://github.com/envoyproxy/envoy/releases/tag/v1.37.6) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.38.4](https://github.com/envoyproxy/envoy/releases/tag/v1.38.4) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.39.1](https://github.com/envoyproxy/envoy/releases/tag/v1.39.1) (`x_refsource_MISC`)

### Affected packages

- `envoy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy+in%3Atitle+-%3E+in%3Atitle))
- `envoy-bin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy-bin+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @lukegb, @charludo

## [CVE-2026-73546](https://nvd.nist.gov/vuln/detail/CVE-2026-73546)

**7.4 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Envoy: Stored XSS in Admin Stats Interface (/stats?format=html)**
Envoy is an open source edge and service proxy designed for cloud-native applications. Prior to 1.36.10, 1.37.6, 1.38.4, and 1.39.1, Envoy's /stats?format=html admin endpoint uses StatsHtmlRender, which sanitizes string statistic values but emits statistic names without HTML encoding. A data-plane component such as grpc_stats with stats_for_all_methods enabled can incorporate attacker-controlled path segments into cached dynamic statistic names. When an operator views the HTML stats page, the stored name can execute script with the admin interface's origin and issue privileged same-origin requests. The relevant scope boundary is that the admin interface must be browser-accessible and an enabled component must persist attacker-influenced text in statistic names. This issue is fixed in versions 1.36.10, 1.37.6, 1.38.4, and 1.39.1.

### References

- [https://github.com/envoyproxy/envoy/security/advisories/GHSA-pv9h-4fxf-7vrg](https://github.com/envoyproxy/envoy/security/advisories/GHSA-pv9h-4fxf-7vrg) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/envoyproxy/envoy/commit/11d34660ca0322eb125d045a564d9d87f016397f](https://github.com/envoyproxy/envoy/commit/11d34660ca0322eb125d045a564d9d87f016397f) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/884d30c56b835d5801733ae1dc38c94a08de23e8](https://github.com/envoyproxy/envoy/commit/884d30c56b835d5801733ae1dc38c94a08de23e8) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/9484e17c34353662f9bfd30c74f61fa8c9ee7b83](https://github.com/envoyproxy/envoy/commit/9484e17c34353662f9bfd30c74f61fa8c9ee7b83) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/ab63a0e52b5a28472f2ff865b6464ae4004f7593](https://github.com/envoyproxy/envoy/commit/ab63a0e52b5a28472f2ff865b6464ae4004f7593) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.36.10](https://github.com/envoyproxy/envoy/releases/tag/v1.36.10) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.37.6](https://github.com/envoyproxy/envoy/releases/tag/v1.37.6) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.38.4](https://github.com/envoyproxy/envoy/releases/tag/v1.38.4) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.39.1](https://github.com/envoyproxy/envoy/releases/tag/v1.39.1) (`x_refsource_MISC`)

### Affected packages

- `envoy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy+in%3Atitle+-%3E+in%3Atitle))
- `envoy-bin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy-bin+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @lukegb, @charludo

## [CVE-2026-73550](https://nvd.nist.gov/vuln/detail/CVE-2026-73550)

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

**Envoy: HTTP/2 Discarded Host Header 200 GB Header-Copy OOM in Envoy**
Envoy is an open source edge and service proxy designed for cloud-native applications. Prior to 1.36.10, 1.37.6, 1.38.4, and 1.39.1, Envoy copies every decoded HTTP/2 Host header value before discarding it when :authority is already present. The discarded value bypasses saveHeader, so its bytes and count are not charged against request header limits. An unauthenticated client can use HPACK indexing to submit many references to a large Host value across a bounded number of streams, forcing extreme header-copy allocation and causing the proxy to be out-of-memory killed. The relevant scope boundary is that the demonstrated amplification uses HTTP/2 HPACK and the duplicate Host discard behavior. This issue is fixed in versions 1.36.10, 1.37.6, 1.38.4, and 1.39.1.

### References

- [https://github.com/envoyproxy/envoy/security/advisories/GHSA-qgf6-qvhw-4hvh](https://github.com/envoyproxy/envoy/security/advisories/GHSA-qgf6-qvhw-4hvh) (`x_refsource_CONFIRM`)
- [https://github.com/envoyproxy/envoy/commit/0910997f70e91d2d20c329bb507bfce44ce01f80](https://github.com/envoyproxy/envoy/commit/0910997f70e91d2d20c329bb507bfce44ce01f80) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/1fec994c868df008cdd4ae285aab58a196fd31f2](https://github.com/envoyproxy/envoy/commit/1fec994c868df008cdd4ae285aab58a196fd31f2) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/3fd0ffee7ac87adf3bc6e421656bb96310512300](https://github.com/envoyproxy/envoy/commit/3fd0ffee7ac87adf3bc6e421656bb96310512300) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/commit/fc75d8e35b0d11acbae18b63a0bd96e32e84f61b](https://github.com/envoyproxy/envoy/commit/fc75d8e35b0d11acbae18b63a0bd96e32e84f61b) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.36.10](https://github.com/envoyproxy/envoy/releases/tag/v1.36.10) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.37.6](https://github.com/envoyproxy/envoy/releases/tag/v1.37.6) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.38.4](https://github.com/envoyproxy/envoy/releases/tag/v1.38.4) (`x_refsource_MISC`)
- [https://github.com/envoyproxy/envoy/releases/tag/v1.39.1](https://github.com/envoyproxy/envoy/releases/tag/v1.39.1) (`x_refsource_MISC`)

### Affected packages

- `envoy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy+in%3Atitle+-%3E+in%3Atitle))
- `envoy-bin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+envoy-bin+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @lukegb, @charludo

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565708
