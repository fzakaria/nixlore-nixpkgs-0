From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] envoy: 1.36.5 -> 1.36.10
Date: Tue, 22 Sep 2026 21:53:43 +0000
Message-ID: <566016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566016
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.envoyproxy.io/docs/envoy/v1.36.10/version_history/v1.36/v1.36

Closes #565708.

Full 1.36.5 -> 1.36.10 changelog
* [1.36.6](https://www.envoyproxy.io/docs/envoy/v1.36.10/version_history/v1.36/v1.36.6.html)
  * Bug fixes:
    * docker: Updates/fixes for release images.
    * dynamic_modules: Fixed a bug where dynamic module filter may result in a incomplete body being sent to upstream or downstream when some filters before or after the dynamic module filter in the chain buffered the body and the dynamic module filter did not.
    * http: Fixed a bug where the internal redirect logic may hang up a request when the request buffer is overflowed.
* [1.36.7](https://www.envoyproxy.io/docs/envoy/v1.36.10/version_history/v1.36/v1.36.7.html)
  * Bug fixes
    * **http2**: Apply nghttp2 CVE-2026-27135 patch.
    * **http2**: Fix: [`CVE-2026-47774`](https://github.com/envoyproxy/envoy/security/advisories/GHSA-22m2-hvr2-xqc8)

      HTTP/2 streams will now be reset if the stream violates the maximum header list size configured via `mutable_max_request_headers_kb`. Note that this is different than the per header size specified by `max_header_field_size_kb`. Uncompressed cookies now count towards this limit to protect Envoys against large uncompressed cookies causing excessive memory usage. Additionally, cookies now also count towards `max_headers_count` limits.
      This behavior can be reverted by setting the runtime guard `envoy.reloadable_features.http2_include_cookies_in_limits` to false.
    * **load_report**: Fixed an issue upon load-report shutdown race with ADS stream. Introduced proper cleanup of the gRPC stream.
    * **oauth2**: Fixed a bug where HMAC verification may exposure a timing side channel that leaks information of
      HMAC secret validity.
    * **oauth2**: Fixed a crash in the OAuth2 filter where AES-CBC decryption of token cookies could spuriously succeed (~1/256) when the configured HMAC secret did not match the secret used to encrypt the cookie (for example after secret rotation, or when receiving legacy unencrypted tokens). The resulting binary "plaintext" was written back into the `Cookie:` request header and tripped a `HeaderString` validation assert. Such plaintexts are now rejected and the original cookie value is preserved, matching the behavior already documented for the explicit decryption-failure case.
* [1.36.8](https://www.envoyproxy.io/docs/envoy/v1.36.10/version_history/v1.36/v1.36.8.html)
  * Bug fixes
    * **runtime**: Fixed a bug where removing an RTDS override for an ``envoy.reloadable_features`` runtime guard
      updated the admin runtime view but left the process-wide runtime guard set to the previous
      overridden value.
  * New features
    * **http2**: Added ``envoy.reloadable_features.http2_max_cookies_size_in_kb`` runtime value to set the limit on the contents of the re-assembled ``cookie`` header. By default there is no limit on the cookie size.
    * **http2**: Added histograms for HTTP/2 header stats, tracking total count of header entries received (including individual ``cookie`` headers), total byte size of header map entries, total length of the re-assebled ``cookie`` header and total count of individual ``cookie`` headers. Histograms are disabled by default and can be enabled by setting the runtime guard ``envoy.reloadable_features.http2_record_histograms`` to ``true``.
      The histograms and the runtime guard will be removed in a future release of Envoy.
* [1.36.9](https://www.envoyproxy.io/docs/envoy/v1.36.10/version_history/v1.36/v1.36.9.html)
  * Incompatible behaviour changes
    * **build**: The contrib extension
      `envoy.network.connection_balance.dlb` (Intel DLB connection balancer)
      has been disabled at the Bazel layer for all builds and platforms due
      to a breakage at the source archive.

      See <https://github.com/envoyproxy/envoy/issues/45491> for local
      workarounds.
  * Bug fixes
    - **dns_filter**: Fix [CVE-2026-48497](https://github.com/envoyproxy/envoy/security/advisories/GHSA-j6g2-wf95-q66q)

      Fix sanity checking of the query name length to avoid abnormal process termination. Use `ENVOY_BUG` in case sanity check fails.

    - **ext_authz**: Fix: [CVE-2026-47205](https://github.com/envoyproxy/envoy/security/advisories/GHSA-mvh9-767w-x47j)

      Fixed a use-after-free crash in the ext_authz filter when per-route service overrides are active and the downstream connection resets during an in-flight authorization check.

    - **ext_proc**: Fix: [CVE-2026-47207](https://github.com/envoyproxy/envoy/security/advisories/GHSA-68cv-hq5f-g6xv)

      Fixed a bug when the ext_proc server sends packed unexpected ProcessingResponses to Envoy.

    - **grpc_stats**: Fix: [CVE-2026-47204](https://github.com/envoyproxy/envoy/security/advisories/GHSA-3jxh-8p6x-7pf6)

      Fixed a crash or use-after-free when gRPC stats filter performs stat tracking on a direct response route.

    - **json**: Fix: [CVE-2026-48042](https://github.com/envoyproxy/envoy/security/advisories/GHSA-f24p-rxw2-g6pv)

      Limit JSON nesting depth at 1000. The limit could be relaxed to 10K by setting the `envoy.reloadable_features.limit_json_parser_nesting_depth` to `false`.

    - **oauth2**: Fix: [CVE-2026-47775](https://github.com/envoyproxy/envoy/security/advisories/GHSA-396h-jpq4-vc7p)

      Addressed a padding oracle in the OAuth2 filter's AES-256-CBC cookie decryption. The filter now supports AES-256-GCM encryption with a `gcm.` algorithm marker, which authenticates the ciphertext and removes the oracle.

      **The fix is opt-in to keep rolling upgrades safe.** On upgrade, the default behaviour is unchanged: cookies are still encrypted with AES-256-CBC and the CBC decrypt path is still reachable, so existing sessions and mixed-version clusters keep working. Two runtime flags control the migration:

      - `envoy.reloadable_features.oauth2_use_gcm_encryption` (default `false`) â€” when set to `true`, `encrypt()` produces AES-256-GCM ciphertexts prefixed with `gcm.`. While `false` (the default), `encrypt()` continues to emit AES-256-CBC ciphertexts with no prefix, wire-compatible with older instances.
      - `envoy.reloadable_features.oauth2_legacy_cbc_decrypt_compat` (default `true`) â€” when `true`, `decrypt()` accepts both `gcm.`-prefixed cookies (via GCM) and legacy cookies (via the legacy CBC fallback). When set to `false`, only `gcm.`-prefixed cookies decrypt, legacy CBC cookies are rejected and the affected users are redirected to the OAuth server to re-authenticate. While the CBC fallback is reachable, it partially reopens CVE-2026-47775.

      You should set `envoy.reloadable_features.oauth2_use_gcm_encryption` to `true` once you have ensured that all instances in your cluster are capable of decrypting GCM-encrypted cookies. And then, you could set `envoy.reloadable_features.oauth2_legacy_cbc_decrypt_compat` to `false` to disable the legacy CBC decryption path at appropriate time.

      **Never set \`\`envoy.reloadable_features.oauth2_legacy_cbc_decrypt_compat\`\` to \`\`false\`\` before you have enabled \`\`envoy.reloadable_features.oauth2_use_gcm_encryption\`\`.**

      Both flags and the AES-256-CBC code paths are scheduled for removal once the migration window has elapsed.

      The OAuth2 filter exposes a new counter `oauth_legacy_cbc_decrypt` that increments each time a cookie is successfully decrypted via the legacy CBC fallback. Operators should watch this stat decay to zero across the migration window before flipping `oauth2_legacy_cbc_decrypt_compat` to `false`.

    - **oauth2**: Fix: [CVE-2026-48090](https://github.com/envoyproxy/envoy/security/advisories/GHSA-3cj2-c63f-q26f)

      Fixed a bug where the asyncronous token change callback could be triggered after the filter had been torn down (`onDestroy()` had been called), which could lead to access dangling pointers and result in UAF/crash.

    - **proxy_protocol**: Fix: [CVE-2026-47692](https://github.com/envoyproxy/envoy/security/advisories/GHSA-wh36-hm39-mm3r)

      Fixed a bug where passthrough TLVs combined with added TLVs could exceed the maximum length, resulting in a mismatch between the size reported in the header and the number of bytes written. This could allow a smuggled request from the host writing the PROXY protocol header to the upstream host. This behavioral change can be reverted by setting the runtime guard `envoy.reloadable_features.proxy_protocol_remove_too_long_tlvs` to `false`.

    - **quic**: Fix: [CVE-2026-48743](https://github.com/envoyproxy/envoy/security/advisories/GHSA-8phg-2h2q-jgxf).

      Validate HTTP/3 headers-only request and response content-length, and reset stream if inconsistent.

      The change is guarded by runtime guard `envoy.reloadable_features.quic_validate_headers_only_content_length`.

    - **quic**: Fix: [GHSA-p7c7-7c47-pwch](https://github.com/envoyproxy/envoy/security/advisories/GHSA-p7c7-7c47-pwch)

      Denial-of-Service Attack Against the HTTP/3 Stack via QPACK Blocked Decoding.

    - **router**: Fix: [CVE-2026-47221](https://github.com/envoyproxy/envoy/security/advisories/GHSA-rcff-gw58-pjpr)

      Fixed an issue when handling HTTP 303 internal redirects for body-less requests. The redirect handling code attempted to drain a request body buffer that was never allocated, causing a segmentation fault.

    - **tcp_statsd_sync**: Fix: [CVE-2026-48706](https://github.com/envoyproxy/envoy/security/advisories/GHSA-7q3f-gwg7-j8g4)

      Fixed a TcpStatsdSync buffer overflow issue with large stats name.

    - **tls**: Fix: \[CVE-2026-47778\](<https://github.com/envoyproxy/envoy/security/advisories/GHSA-f8x4-rw5x-f3r7>)

      Fixes an issue where Envoy could fail to validate the Subject Alternative Name (SAN) of a peer certificate if the SAN contained an embedded NUL byte. Previously, the SAN parsing was vulnerable to NUL byte truncation in some configurations, potentially leading to incorrect trust decisions.

    - **wasm**: Bump `com_github_wasmtime` to resolve CVE-2026-47261.

    - **zstd**: Fix: [CVE-2026-48044](https://github.com/envoyproxy/envoy/security/advisories/GHSA-m3p9-47wh-88wg)

      Fixed a memory exhaustion vulnerability in the Zstd decompressor where the `MaxInflateRatio` limit was only checked after each input slice was fully processed, allowing a maliciously crafted compressed payload to expand to hundreds of MB within a single `process()` call. The inflate ratio limit is now enforced inside the inner decompression loop, matching the gzip and brotli decompressors and aborting decompression as soon as the threshold is breached.
* [1.36.10](https://www.envoyproxy.io/docs/envoy/v1.36.10/version_history/v1.36/v1.36.10.html)
  * Minor behavior changes
    - **rbac**: Fix: [CVE-2026-73553](https://github.com/envoyproxy/envoy/security/advisories/GHSA-77x5-xqjg-hprq)

      RBAC path matching (via `PathMatcher` and `UriTemplateMatcher`) now respects the route's `ignore_path_parameters_in_path_matching` configuration. When enabled on a route, the RBAC filter will strip path parameters (everything after a semicolon in each path segment, e.g., transforming `/admin;x=y/action;foo=bar` to `/admin/action`) before evaluating the path match. This ensures path matching consistency between the Router and the RBAC filter, preventing authorization bypasses where an attacker could append path parameters to bypass RBAC rules while still being routed to the protected endpoint.

      This behavioral change can be temporarily reverted by setting the runtime guard `envoy.reloadable_features.rbac_respect_ignore_path_parameters` to `false`.
  * Bug fixes
    - **ext_authz**: Fix: [CVE-2026-50572](https://github.com/envoyproxy/envoy/security/advisories/GHSA-q8wp-gf7q-m8cv)

      Fixed UAF when ext_authz over HTTP causes request to be rejected.

    - **ext_authz**: Fix: [CVE-2026-73547](https://github.com/envoyproxy/envoy/security/advisories/GHSA-87ph-jqwm-pg6r)

      Fixed abnormal process termination when Envoy calls ext_authz service with requests without URI path (i.e. CONNECT).

    - **ext_proc**: Fixed a bug to support two ext_proc filters configured in the chain. This change can be reverted by setting the runtime guard `envoy.reloadable_features.ext_proc_inject_data_with_state_update` to `false`.

    - **ext_proc**: Fixed multiple lifetime bugs in the external processing (`ext_proc`) filter and the underlying gRPC async client that could lead to use-after-free or double delivery of callbacks. The gRPC `async client <envoy_v3_api_msg_config.core.v3.GrpcService>` now holds an optional reference to its stream callbacks and drops it once the stream is cleaned up or the owner detaches via `waitForRemoteCloseAndDelete()`, so a stream that outlives its callbacks (for example while awaiting remote close) no longer invokes callbacks on freed memory. Re-entrant resets during stream initialization are guarded so remote close is not notified (and the tracing span not finished) twice when the cluster is missing or stream creation fails synchronously, and half-close/cleanup no longer dereference a stream that was never established. The `ext_proc` `ThreadLocalStreamManager` and `ProcessorStreamImpl` now close any still-open streams on destruction to avoid dangling references into the underlying gRPC stream.

    - **html**: Fix: [CVE-2026-73546](https://github.com/envoyproxy/envoy/security/advisories/GHSA-pv9h-4fxf-7vrg)

      Sanitize stat names before converting them to HTML. The change is guarded by runtime guard `envoy.reloadable_features.sanitize_html_stats_names`.

    - **http**: Fix: [CVE-2026-73548](https://github.com/envoyproxy/envoy/security/advisories/GHSA-3vhp-c83q-jqc2).

      Fixed a vulnerability where payload sent before a generic HTTP upgrade was accepted could be interpreted as a pipelined HTTP/1 request and poison a shared upstream connection. Generic upgrade payload is now paused until the upstream accepts the upgrade. This change can be temporarily reverted by setting `envoy.reloadable_features.http_pause_generic_upgrade_request_body` to `false`.

    - **http**: Fixed a request/response body data-loss bug in the HTTP filter manager. When a filter stopped iteration on headers (for example a wasm filter with `allow_on_headers_stop_iteration`, which maps to a single-iteration stop rather than `StopAllIterationAndWatermark`), resumed asynchronously, and then on a subsequent body frame moved that frame into the filter-manager buffer via `addDecodedData()`/`addEncodedData()` before returning `Continue`, the now-empty frame was forwarded down the chain and the buffered bytes were silently dropped. This corrupted large streamed request bodies (for example one 16 KiB chunk lost when chained with an `ext_proc` filter in `FULL_DUPLEX_STREAMED` mode). The just-buffered data is now forwarded instead of the empty frame. This behavioral change can be reverted by setting the runtime guard `envoy.reloadable_features.filter_manager_forward_added_data_on_continue` to `false`.

    - **http2**: Fix: [CVE-2026-73513](https://github.com/envoyproxy/envoy/security/advisories/GHSA-jjmm-fw8p-crpw)

      Fixed abnormal process termination when Envoy receives trailers without the END_STREAM flag over HTTP/2 protocol.

    - **http2**: Fixes [CVE-2026-73550](https://github.com/envoyproxy/envoy/security/advisories/GHSA-qgf6-qvhw-4hvh)

      Account for the length of dropped `Host` headers in HTTP/2 request header map size and count limits. `Host` headers are dropped when they match HTTP/2 `` `:authority `` header.

      This behavioral change can be reverted by setting the runtime guard `envoy.reloadable_features.http2_track_size_of_dropped_host_header` to `false`.

    - **http3**: Fix: [CVE-2026-48521](https://github.com/envoyproxy/envoy/security/advisories/GHSA-5vff-j9p4-38j3)

      Fixed abnormal process termination when Envoy is configured to automatically select a protocol with upstream server based on ALPN and the server uses HTTP/3.

    - **http3**: Fix: [CVE-2026-73512](https://github.com/envoyproxy/envoy/security/advisories/GHSA-r6j2-mrm5-72mg)

      Fixed UAF when Envoy receives specifically timed sequence of HTTP/3 frames.

    - **quic**: Fix: [CVE-2026-73549](https://github.com/envoyproxy/envoy/security/advisories/GHSA-jp5f-qr64-c9vw)

      Fixed a crash when handling scoped IPv6 addresses in QUIC client connection and Original Dst cluster.

    - **router**: Fixed a lifetime bug in dynamic forward proxy async host selection when the cluster is removed while lookup is still pending. Pending lookups are now cleaned up on DFP load balancer teardown, and the router no longer resumes async completion through a stale cluster reference.

    - **safe_regex**: Fix [CVE-2026-73552](https://github.com/envoyproxy/envoy/security/advisories/GHSA-23xh-2qxr-3xv8)

      Switch safe_regex charset mode from UTF-8 to Latin1. HTTP headers are not UTF-8 encoded and must use Latin1 charset for regex expressions. This behavioral change can be temporarily reverted by setting runtime guard `envoy.reloadable_features.re2_use_latin1_mode` to `false`.

    - **url_normalization**: Fixes [CVE-2026-73511](https://github.com/envoyproxy/envoy/security/advisories/GHSA-m745-gh6x-349x)

      Strip path parameters from individual path segments per <https://datatracker.ietf.org/doc/html/rfc3986#section-3.3>

      This behavioral change can be temporarily reverted by setting runtime guard `envoy.reloadable_features.strip_path_parameters_per_segment` to `false`.

    - **url_normalization**: Fixes [CVE-2026-73551](https://github.com/envoyproxy/envoy/security/advisories/GHSA-2w8w-rfw7-8gg4)

      Strip URL path parameters from dot and dotdot segments (segments that start with `/..;` or `/.;`). This allows path canonicalization to interpret them correctly. Stripping of path parameters from dot and dotdot segments occurs only if the `normalize_path` configuration option is enabled.

      This behavioral change can be temporarily reverted by setting runtime guard `envoy.reloadable_features.strip_dotdot_segments_with_parameters` to `false`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566016
base-commit: 7a1aa81577203ff5b7ec48f541b9eb20c01e584c
