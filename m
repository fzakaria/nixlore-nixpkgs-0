From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docling: security issues < 2.132.0
Date: Tue, 06 Oct 2026 14:02:13 +0000
Message-ID: <570893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570893
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2911)

## [CVE-2026-105746](https://tracker.security.nixos.org/suggestions/by-id/48310) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-105746))

**2.2 LOW** | CVSS:3.1/AV:N/AC:H/PR:H/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Docling: KServe v2 OCR engine does not enforce enable_remote_services**
Docling simplifies document processing by parsing diverse formats and providing integrations with the generative AI ecosystem. From 2.83.0 until 2.131.0, the KServeV2OcrModel class defined in docling/models/stages/ocr/kserve_v2_ocr_model.py sends page images to its configured endpoint without checking the pipeline_options.enable_remote_services setting, even when the caller sets that policy control to false. The StandardPdfPipeline._make_ocr_model method also fails to pass the flag into the OCR factory, allowing remote OCR processing in configurations that rely on remote services being disabled. The destination is configured by the caller rather than selected by an attacker. This issue is fixed in 2.131.0.

### References

- [https://github.com/docling-project/docling/security/advisories/GHSA-h42j-9hcc-3cwc](https://github.com/docling-project/docling/security/advisories/GHSA-h42j-9hcc-3cwc) (`x_refsource_CONFIRM`)
- [https://github.com/docling-project/docling/pull/4418](https://github.com/docling-project/docling/pull/4418) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/commit/7d6d0c4810dff4885017c53890be6dc5a22ca68b](https://github.com/docling-project/docling/commit/7d6d0c4810dff4885017c53890be6dc5a22ca68b) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/releases/tag/v2.131.0](https://github.com/docling-project/docling/releases/tag/v2.131.0) (`x_refsource_MISC`)

## [CVE-2026-105751](https://tracker.security.nixos.org/suggestions/by-id/48311) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-105751))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:A/VC:H/VI:N/VA:N/SC:L/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Docling: Arbitrary local file read via draw:image xlink:href in the OpenDocument backend**
Docling simplifies document processing by parsing diverse formats and providing integrations with the generative AI ecosystem. From 2.107.0 until 2.120.3, docling/backend/opendocument_backend.py uses the xlink:href attribute value of a draw:image element as a filesystem path when the referenced part is not found in the document archive. The _image_ref_from_odf_image function reads that attacker-controlled path without a scheme check, extraction-directory confinement, or the enable_local_fetch setting used by other backends. Readable files that Pillow can decode as images are embedded in converted output, and other existing paths can be distinguished through the attempted read. This issue is fixed in 2.120.3.

### References

- [https://github.com/docling-project/docling/security/advisories/GHSA-4xhp-xg4w-8ppm](https://github.com/docling-project/docling/security/advisories/GHSA-4xhp-xg4w-8ppm) (`x_refsource_CONFIRM`)
- [https://github.com/docling-project/docling/pull/4015](https://github.com/docling-project/docling/pull/4015) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/commit/6ee9965adfc364b3696a67c825ec2f0d9cee4311](https://github.com/docling-project/docling/commit/6ee9965adfc364b3696a67c825ec2f0d9cee4311) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/releases/tag/v2.120.3](https://github.com/docling-project/docling/releases/tag/v2.120.3) (`x_refsource_MISC`)

## [CVE-2026-105742](https://tracker.security.nixos.org/suggestions/by-id/48339) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-105742))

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

**Docling: Configured HTTP headers sent to every remote image host named by a document**
Docling simplifies document processing by parsing diverse formats and providing integrations with the generative AI ecosystem. From 2.95.0 until 2.132.0, the HTML image resource loader in docling/backend/utils/image_resource_loader.py forwards headers configured through the HTMLBackendOptions.headers setting to every remote image URL named by an untrusted document when enable_remote_fetch=True and fetch_images=True. The loader does not restrict those credentials to the source document's origin, allowing requests that carry custom headers such as API keys and cookies to follow cross-origin redirects and expose the caller's configured credentials to a document author. The default configuration is not affected because remote fetching and configured headers are required. This issue is fixed in 2.132.0.

### References

- [https://github.com/docling-project/docling/security/advisories/GHSA-p3fw-7699-7926](https://github.com/docling-project/docling/security/advisories/GHSA-p3fw-7699-7926) (`x_refsource_CONFIRM`)
- [https://github.com/docling-project/docling/pull/4420](https://github.com/docling-project/docling/pull/4420) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/commit/5e469137f275ffc443306a30d12a3a45bceb80fb](https://github.com/docling-project/docling/commit/5e469137f275ffc443306a30d12a3a45bceb80fb) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/releases/tag/v2.132.0](https://github.com/docling-project/docling/releases/tag/v2.132.0) (`x_refsource_MISC`)

## [CVE-2026-105748](https://tracker.security.nixos.org/suggestions/by-id/48416) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-105748))

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Docling: Crafted DoclingDocument JSON embeds local image files into converted output**
Docling simplifies document processing by parsing diverse formats and providing integrations with the generative AI ecosystem. From 2.16.0 until 2.131.0, the InputFormat.JSON_DOCLING backend in docling/backend/json/docling_json_backend.py validates serialized DoclingDocument input without rejecting picture image references that contain local paths or file URIs. When the document is enriched or exported with ImageRefMode.EMBEDDED, the DoclingDocument._with_embedded_pictures and ImageRef.pil_image methods can open those references and place readable image bytes in Markdown or HTML output. Disclosure is limited to files Pillow can decode as images, while differing decode behavior can also reveal whether a path exists. Direct untrusted loading through docling-core is outside this Docling fix. This issue is fixed in 2.131.0.

### References

- [https://github.com/docling-project/docling/security/advisories/GHSA-p944-4xh2-x776](https://github.com/docling-project/docling/security/advisories/GHSA-p944-4xh2-x776) (`x_refsource_CONFIRM`)
- [https://github.com/docling-project/docling/pull/4417](https://github.com/docling-project/docling/pull/4417) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/commit/d4bb776884aba9aa3132f54773f420853cf7afe4](https://github.com/docling-project/docling/commit/d4bb776884aba9aa3132f54773f420853cf7afe4) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/releases/tag/v2.131.0](https://github.com/docling-project/docling/releases/tag/v2.131.0) (`x_refsource_MISC`)

## [CVE-2026-105745](https://tracker.security.nixos.org/suggestions/by-id/48518) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-105745))

**6.7 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:L/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Docling: Plugin entry points are imported before the allow_external_plugins check**
Docling simplifies document processing by parsing diverse formats and providing integrations with the generative AI ecosystem. From 2.27.0 until 2.131.0, Docling plugin factories in docling/models/factories/base_factory.py call load_setuptools_entrypoints() before applying the allow_external_plugins setting, so every module registered in the Docling entry-point group is imported even when external plugins are disabled. An installed third-party or compromised package can therefore execute import-time code when Docling starts, while the subsequent namespace filter misleadingly reports that the plugin was not loaded. This issue is fixed in 2.131.0.

### References

- [https://github.com/docling-project/docling/security/advisories/GHSA-9jxx-vjrv-h2rq](https://github.com/docling-project/docling/security/advisories/GHSA-9jxx-vjrv-h2rq) (`x_refsource_CONFIRM`)
- [https://github.com/docling-project/docling/pull/4413](https://github.com/docling-project/docling/pull/4413) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/commit/0f443b3786e98688a2da3b7c8f56fe5e46af876c](https://github.com/docling-project/docling/commit/0f443b3786e98688a2da3b7c8f56fe5e46af876c) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/releases/tag/v2.131.0](https://github.com/docling-project/docling/releases/tag/v2.131.0) (`x_refsource_MISC`)

## [CVE-2026-105750](https://tracker.security.nixos.org/suggestions/by-id/48366) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-105750))

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Docling: `enable_local_fetch` is not enforced in HTML browser-rendering mode**
Docling simplifies document processing by parsing diverse formats and providing integrations with the generative AI ecosystem. From 2.82.0 until 2.118.1, HTMLBackendOptions(render_page=True) permits file URLs because HTMLDocumentBackend._get_browser_request_block_reason does not enforce the enable_local_fetch setting or confine local requests to the source document directory. Crafted path-backed HTML can embed a readable local text file in a browser-rendered page image when Playwright is installed. Only filesystem Path inputs are affected because stream inputs use an opaque origin, and the default configuration, command-line interface, docling-serve, and non-rendering backends are not affected. This issue is fixed in 2.118.1.

### References

- [https://github.com/docling-project/docling/security/advisories/GHSA-q43m-vhcp-mhvm](https://github.com/docling-project/docling/security/advisories/GHSA-q43m-vhcp-mhvm) (`x_refsource_CONFIRM`)
- [https://github.com/docling-project/docling/pull/3948](https://github.com/docling-project/docling/pull/3948) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/commit/1612b8875b0937447ce3122536fb5360a7102a0a](https://github.com/docling-project/docling/commit/1612b8875b0937447ce3122536fb5360a7102a0a) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/releases/tag/v2.118.1](https://github.com/docling-project/docling/releases/tag/v2.118.1) (`x_refsource_MISC`)

## [CVE-2026-105747](https://tracker.security.nixos.org/suggestions/by-id/48381) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-105747))

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Docling: METS-GBS archive member limit enforced after full member enumeration (memory exhaustion during format detection)**
Docling simplifies document processing by parsing diverse formats and providing integrations with the generative AI ecosystem. From 2.45.0 until 2.131.0, METS-GBS format detection in docling/datamodel/document.py and the backend in docling/backend/mets_gbs_backend.py call tarfile.TarFile.getmembers() before enforcing the max_member_count limit, causing the full archive member list to be allocated before the limit can stop processing. A small gzip-compressed tar archive with a very large number of empty members can therefore consume memory proportional to the declared member count, including during format detection before the allowed_formats restriction is applied. This issue is a residual weakness in the member-count protection added for CVE-2026-44018. This issue is fixed in 2.131.0.

### References

- [https://github.com/docling-project/docling/security/advisories/GHSA-3cr3-8m4c-fpxw](https://github.com/docling-project/docling/security/advisories/GHSA-3cr3-8m4c-fpxw) (`x_refsource_CONFIRM`)
- [https://github.com/docling-project/docling/pull/4412](https://github.com/docling-project/docling/pull/4412) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/commit/ebae65cd71c37c88b36185b406a449b92d8f7ffa](https://github.com/docling-project/docling/commit/ebae65cd71c37c88b36185b406a449b92d8f7ffa) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/releases/tag/v2.131.0](https://github.com/docling-project/docling/releases/tag/v2.131.0) (`x_refsource_MISC`)

## [CVE-2026-105743](https://tracker.security.nixos.org/suggestions/by-id/48348) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-105743))

**4.0 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:C/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Docling: SSRF guard bypass in remote resource fetching (DNS rebinding / multi-record resolution; no IP validation in HTML render mode)**
Docling simplifies document processing by parsing diverse formats and providing integrations with the generative AI ecosystem. From 2.91.0 until 2.132.0, validate_url_safety in docling/backend/utils/image_resource_loader.py validates a hostname with a single IPv4 lookup and then allows the HTTP client to resolve and parse the original URL again, permitting DNS rebinding, mixed public and internal address records, and backslash authority parser disagreement to reach internal services. HTMLBackendOptions(render_page=True) also allows HTTP and HTTPS browser requests without validating their resolved destination. Exploitation requires remote fetching to be enabled, and response content is exposed only when it is decoded as an image or passively rendered in a page screenshot. This issue is fixed in 2.132.0.

### References

- [https://github.com/docling-project/docling/security/advisories/GHSA-pc36-qwjq-x68c](https://github.com/docling-project/docling/security/advisories/GHSA-pc36-qwjq-x68c) (`x_refsource_CONFIRM`)
- [https://github.com/docling-project/docling/pull/4420](https://github.com/docling-project/docling/pull/4420) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/commit/5e469137f275ffc443306a30d12a3a45bceb80fb](https://github.com/docling-project/docling/commit/5e469137f275ffc443306a30d12a3a45bceb80fb) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/releases/tag/v2.132.0](https://github.com/docling-project/docling/releases/tag/v2.132.0) (`x_refsource_MISC`)

## [CVE-2026-105744](https://tracker.security.nixos.org/suggestions/by-id/48288) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-105744))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Docling: Arbitrary file read/write (and command execution when shell-escape is enabled) when rendering untrusted TikZ with the opt-in Tectonic engine**
Docling simplifies document processing by parsing diverse formats and providing integrations with the generative AI ecosystem. From 2.94.0 until 2.132.0, callers that opt into LatexBackendOptions(tikz_engine="tectonic") invoke docling/backend/latex/engines/tectonic.py to compile an untrusted TikZ body and document preamble without restricting TeX file primitives including \openin and \openout. Crafted input can read files available to the converter and create or overwrite writable files, and enabling the tikz_engine_allow_shell_escape option additionally permits shell commands through TeX. The default configuration, which does not enable Tectonic rendering, is not affected. This vulnerability is fixed in 2.132.0.

### References

- [https://github.com/docling-project/docling/security/advisories/GHSA-x3q2-h9hx-4r4j](https://github.com/docling-project/docling/security/advisories/GHSA-x3q2-h9hx-4r4j) (`x_refsource_CONFIRM`)
- [https://github.com/docling-project/docling/pull/4419](https://github.com/docling-project/docling/pull/4419) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/commit/38b6fa0a465d46fdacbbec333f50fa19c4f6b342](https://github.com/docling-project/docling/commit/38b6fa0a465d46fdacbbec333f50fa19c4f6b342) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/releases/tag/v2.132.0](https://github.com/docling-project/docling/releases/tag/v2.132.0) (`x_refsource_MISC`)

## [CVE-2026-105749](https://tracker.security.nixos.org/suggestions/by-id/48383) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-105749))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Docling: Unbounded table rowspan/colspan in HTML, JATS, ODS and BoxNote backends causes CPU/memory exhaustion**
Docling simplifies document processing by parsing diverse formats and providing integrations with the generative AI ecosystem. From 2.0.0 until 2.131.0, the HTML, JATS, OpenDocument spreadsheet, and BoxNote backends, including docling/backend/html_backend.py, docling/backend/jats_backend.py, and docling/backend/boxnote_backend.py, accept the rowspan and colspan attribute values without an upper bound and execute loops or allocate a table grid proportional to the declared span. A very small document can therefore cause sustained CPU use or multi-gigabyte memory allocation, and the document_timeout setting does not interrupt the single backend conversion call. Export through the TableData.grid property can further materialize the oversized grid. This issue is fixed in 2.131.0.

### References

- [https://github.com/docling-project/docling/security/advisories/GHSA-cgc7-9qp3-86m3](https://github.com/docling-project/docling/security/advisories/GHSA-cgc7-9qp3-86m3) (`x_refsource_CONFIRM`)
- [https://github.com/docling-project/docling/pull/4414](https://github.com/docling-project/docling/pull/4414) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/commit/c5b4429cc6500a344c13edeb22e67610c2159b09](https://github.com/docling-project/docling/commit/c5b4429cc6500a344c13edeb22e67610c2159b09) (`x_refsource_MISC`)
- [https://github.com/docling-project/docling/releases/tag/v2.131.0](https://github.com/docling-project/docling/releases/tag/v2.131.0) (`x_refsource_MISC`)

## Affected packages

- `docling` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+docling+in%3Atitle+-%3E+in%3Atitle))
- `python313Packages.docling` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.docling+in%3Atitle+-%3E+in%3Atitle))
- `python314Packages.docling` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.docling+in%3Atitle+-%3E+in%3Atitle))
- `python313Packages.docling-slim` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.docling-slim+in%3Atitle+-%3E+in%3Atitle))
- `python314Packages.docling-slim` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.docling-slim+in%3Atitle+-%3E+in%3Atitle))

## Affected package maintainers

@GaetanLepage, @happysalada

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570893
