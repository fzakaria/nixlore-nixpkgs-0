From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: datamodel-code-generator: security issues < 0.64.0 (backports needed)
Date: Wed, 29 Jul 2026 07:04:23 +0000
Message-ID: <546984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546984
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2301)

## [CVE-2026-54691](https://nvd.nist.gov/vuln/detail/CVE-2026-54691)

**8.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**datamodel-code-generator vulnerable to SSRF via --url: no host/IP validation, follows redirects**
datamodel-code-generator generates Python data models from schema definitions. From 0.9.1 until 0.61.0, src/datamodel_code_generator/http.py http.get_body accepts --url targets and redirect chain targets without host/IP validation, allowing server-side request forgery against loopback, private, link-local, metadata, and other network-accessible resources. This issue is fixed in version 0.61.0.

### References

- [https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-rfr2-mq9m-x2qx](https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-rfr2-mq9m-x2qx) (`x_refsource_CONFIRM`)
- [https://github.com/koxudaxi/datamodel-code-generator/commit/5fdba4a09f2d7a9996a504975b7ef7d63e3715bb](https://github.com/koxudaxi/datamodel-code-generator/commit/5fdba4a09f2d7a9996a504975b7ef7d63e3715bb) (`x_refsource_MISC`)
- [https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.61.0](https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.61.0) (`x_refsource_MISC`)

### Affected packages

- `datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python313Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python314Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
Affected package maintainers: cc @Tochiaha

## [CVE-2026-55391](https://nvd.nist.gov/vuln/detail/CVE-2026-55391)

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

**datamodel-code-generator vulnerable to SSRF protection bypass via DNS rebinding**
datamodel-code-generator generates Pydantic v2 models, dataclasses, TypedDict, and msgspec.Struct from OpenAPI, JSON Schema, GraphQL, Avro, Protobuf, and raw JSON, YAML, or CSV. Prior to 0.63.0, datamodel-code-generator validates a URL host once in src/datamodel_code_generator/http.py through get_body, _validate_url_for_fetch, and _get_ips_from_host, but then lets httpx resolve the host again for the connection, allowing DNS rebinding to bypass allow_private_network=False and reach internal services. This issue is fixed in version 0.63.0.

### References

- [https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-vx7x-vcc2-c44g](https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-vx7x-vcc2-c44g) (`x_refsource_CONFIRM`)
- [https://github.com/koxudaxi/datamodel-code-generator/commit/25c8b7e497419eb20b230fa3318c04f9bebc5a6f](https://github.com/koxudaxi/datamodel-code-generator/commit/25c8b7e497419eb20b230fa3318c04f9bebc5a6f) (`x_refsource_MISC`)
- [https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.63.0](https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.63.0) (`x_refsource_MISC`)

### Affected packages

- `datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python313Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python314Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
Affected package maintainers: cc @Tochiaha

## [CVE-2026-54656](https://nvd.nist.gov/vuln/detail/CVE-2026-54656)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**`datamodel-code-generator` vulnerable to code execution on import via unescaped `validators` entries in --extra-template-data**
datamodel-code-generator generates Pydantic v2 models, dataclasses, TypedDict, and msgspec.Struct from OpenAPI, JSON Schema, GraphQL, Avro, Protobuf, and raw JSON, YAML, or CSV. From 0.52.1 until 0.60.2, datamodel-code-generator interpolates validators from --extra-template-data in src/datamodel_code_generator/model/pydantic_v2/base_model.py through _process_validators into @field_validator decorators without safe validation, allowing Python code execution when the generated Pydantic v2 model is imported. This issue is fixed in version 0.60.2.

### References

- [https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-8m8r-38jm-f355](https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-8m8r-38jm-f355) (`x_refsource_CONFIRM`)
- [https://github.com/koxudaxi/datamodel-code-generator/commit/a43d02906111a2fdcaf13ee5b62eb2da85376f19](https://github.com/koxudaxi/datamodel-code-generator/commit/a43d02906111a2fdcaf13ee5b62eb2da85376f19) (`x_refsource_MISC`)
- [https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.60.2](https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.60.2) (`x_refsource_MISC`)

### Affected packages

- `datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python313Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python314Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
Affected package maintainers: cc @Tochiaha

## [CVE-2026-55403](https://nvd.nist.gov/vuln/detail/CVE-2026-55403)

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

**datamodel-code-generator: Authorization / request headers leaked to cross-origin redirect target when fetching remote schemas**
datamodel-code-generator generates Python data models from schema definitions. Prior to 0.63.0, src/datamodel_code_generator/http.py get_body reuses Authorization, Cookie, and Proxy-Authorization headers when following cross-origin redirects while fetching remote schemas, allowing credentials scoped to one schema host to be leaked to another redirect target. This issue is fixed in version 0.63.0.

### References

- [https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-r5vv-ff45-prp2](https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-r5vv-ff45-prp2) (`x_refsource_CONFIRM`)
- [https://github.com/koxudaxi/datamodel-code-generator/commit/a585c037c8307b7aae815de193b7fe1c4c44994b](https://github.com/koxudaxi/datamodel-code-generator/commit/a585c037c8307b7aae815de193b7fe1c4c44994b) (`x_refsource_MISC`)
- [https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.63.0](https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.63.0) (`x_refsource_MISC`)

### Affected packages

- `datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python313Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python314Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
Affected package maintainers: cc @Tochiaha

## [CVE-2026-55390](https://nvd.nist.gov/vuln/detail/CVE-2026-55390)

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

**Arbitrary local file read via XSD `schemaLocation` (`xs:include`/`xs:import`) path traversal, with no remote-ref gate**
datamodel-code-generator generates Python data models from schema definitions. From 0.59.0 until 0.62.0, XML Schema parsing in src/datamodel_code_generator/parser/xmlschema.py for --input-file-type xmlschema resolves xs:include, xs:import, xs:redefine, and xs:override schemaLocation values outside the input base path, allowing arbitrary local files to be read and reflected into generated models. This issue is fixed in version 0.62.0.

### References

- [https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-442q-2j6p-642g](https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-442q-2j6p-642g) (`x_refsource_CONFIRM`)
- [https://github.com/koxudaxi/datamodel-code-generator/commit/d2d5cecd9fd3a2a6dbf148bf0740b83a11fc6820](https://github.com/koxudaxi/datamodel-code-generator/commit/d2d5cecd9fd3a2a6dbf148bf0740b83a11fc6820) (`x_refsource_MISC`)
- [https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.62.0](https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.62.0) (`x_refsource_MISC`)

### Affected packages

- `datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python313Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python314Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
Affected package maintainers: cc @Tochiaha

## [CVE-2026-55389](https://nvd.nist.gov/vuln/detail/CVE-2026-55389)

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

**datamodel-code-generator vulnerable to arbitrary local file read via JSON-Schema `$ref` (`file://` and `../` traversal), bypassing `--no-allow-remote-refs`**
datamodel-code-generator generates Pydantic v2 models, dataclasses, TypedDict, and msgspec.Struct from OpenAPI, JSON Schema, GraphQL, Avro, Protobuf, and raw JSON, YAML, or CSV. Prior to 0.62.0, datamodel-code-generator resolves JSON Schema $ref targets in src/datamodel_code_generator/parser/jsonschema.py through is_url and _get_ref_body without containing file:// or ../ traversal references to the input directory and without honoring --no-allow-remote-refs, allowing arbitrary local file reads. This issue is fixed in version 0.62.0.

### References

- [https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-8359-h9fx-j6v9](https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-8359-h9fx-j6v9) (`x_refsource_CONFIRM`)
- [https://github.com/koxudaxi/datamodel-code-generator/commit/2ff4a72b4550a2b2069754c5b075b1655067e5fb](https://github.com/koxudaxi/datamodel-code-generator/commit/2ff4a72b4550a2b2069754c5b075b1655067e5fb) (`x_refsource_MISC`)
- [https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.62.0](https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.62.0) (`x_refsource_MISC`)

### Affected packages

- `datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python313Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python314Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
Affected package maintainers: cc @Tochiaha

## [CVE-2026-55415](https://nvd.nist.gov/vuln/detail/CVE-2026-55415)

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

**datamodel-code-generator vulnerable to code injection via `x-python-import` / `customTypePath` in generated import statements**
datamodel-code-generator generates Pydantic v2 models, dataclasses, TypedDict, and msgspec.Struct from OpenAPI, JSON Schema, GraphQL, Avro, Protobuf, and raw JSON, YAML, or CSV. From 0.11.6 until 0.64.0, datamodel-code-generator allows attacker-controlled x-python-import or customTypePath schema extensions to reach src/datamodel_code_generator/parser/jsonschema.py and generated import handling through Import.from_full_path and Imports.create_line in src/datamodel_code_generator/imports.py, allowing a newline to break out of an import statement and execute Python code when the generated model is imported. This issue is fixed in version 0.64.0.

### References

- [https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-5578-w22f-pfx9](https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-5578-w22f-pfx9) (`x_refsource_CONFIRM`)
- [https://github.com/koxudaxi/datamodel-code-generator/commit/577d49569c2254c371a97e495020ae2238a73b84](https://github.com/koxudaxi/datamodel-code-generator/commit/577d49569c2254c371a97e495020ae2238a73b84) (`x_refsource_MISC`)
- [https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.64.0](https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.64.0) (`x_refsource_MISC`)

### Affected packages

- `datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python313Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python314Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
Affected package maintainers: cc @Tochiaha

## [CVE-2026-54621](https://nvd.nist.gov/vuln/detail/CVE-2026-54621)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**`datamodel-code-generator` vulnerable to code injection via unescaped carriage return in GraphQL Union description**
datamodel-code-generator generates Python data models from schema definitions. Prior to 0.60.1, GraphQL Union description values in src/datamodel_code_generator/model/template/UnionTypeStatement.jinja2 and src/datamodel_code_generator/model/template/UnionTypeStatement.py312.jinja2 are rendered into Python comments without neutralizing carriage returns in Python # comments, allowing attacker-controlled GraphQL schema content to inject Python code into generated models that runs when imported. This issue is fixed in version 0.60.1.

### References

- [https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-j884-q54q-mmx3](https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-j884-q54q-mmx3) (`x_refsource_CONFIRM`)
- [https://github.com/koxudaxi/datamodel-code-generator/commit/aec47bc414779f4a9992b3919c8f7663afd6c988](https://github.com/koxudaxi/datamodel-code-generator/commit/aec47bc414779f4a9992b3919c8f7663afd6c988) (`x_refsource_MISC`)
- [https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.60.1](https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.60.1) (`x_refsource_MISC`)

### Affected packages

- `datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python313Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python314Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
Affected package maintainers: cc @Tochiaha

## [CVE-2026-54654](https://nvd.nist.gov/vuln/detail/CVE-2026-54654)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**`datamodel-code-generator` vulnerable to code injection via unescaped carriage return in `--extra-template-data` `comment` field**
datamodel-code-generator generates Python data models from schema definitions. From 0.14.1 until 0.60.2, the --extra-template-data comment field is rendered into Python comments in src/datamodel_code_generator/model/template/TypeAliasAnnotation.jinja2, src/datamodel_code_generator/model/template/TypedDict.jinja2, src/datamodel_code_generator/model/template/dataclass.jinja2, src/datamodel_code_generator/model/template/msgspec.Struct.jinja2, src/datamodel_code_generator/model/template/pydantic/BaseModel.jinja2, and src/datamodel_code_generator/model/template/pydantic_v2/BaseModel.jinja2 without neutralizing carriage returns in Python # comments, allowing an attacker-controlled comment value to inject Python code into generated models that runs when imported. This issue is fixed in version 0.60.2.

### References

- [https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-wjv6-jcfj-mf9r](https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-wjv6-jcfj-mf9r) (`x_refsource_CONFIRM`)
- [https://github.com/koxudaxi/datamodel-code-generator/commit/b73abb5cd703a50471b8950bbd3bd0b82ad71de7](https://github.com/koxudaxi/datamodel-code-generator/commit/b73abb5cd703a50471b8950bbd3bd0b82ad71de7) (`x_refsource_MISC`)
- [https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.60.2](https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.60.2) (`x_refsource_MISC`)

### Affected packages

- `datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python313Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python314Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
Affected package maintainers: cc @Tochiaha

## [CVE-2026-54655](https://nvd.nist.gov/vuln/detail/CVE-2026-54655)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**`datamodel-code-generator` vulnerable to code execution on import via `x-python-type` JSON-Schema extension in datamodel-code-generator**
datamodel-code-generator generates Python data models from schema definitions. From 0.51.0 until 0.60.2, x-python-type values parsed by src/datamodel_code_generator/parser/jsonschema.py in _get_python_type_override are inserted into generated field annotations without sufficient validation, allowing attacker-controlled JSON Schema content to execute Python code when the generated module is imported. This issue is fixed in version 0.60.2.

### References

- [https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-m34r-v34r-rf9q](https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-m34r-v34r-rf9q) (`x_refsource_CONFIRM`)
- [https://github.com/koxudaxi/datamodel-code-generator/commit/2c93c9b712f43391dcfa975a1e4aa0b7c93ccbba](https://github.com/koxudaxi/datamodel-code-generator/commit/2c93c9b712f43391dcfa975a1e4aa0b7c93ccbba) (`x_refsource_MISC`)
- [https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.60.2](https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.60.2) (`x_refsource_MISC`)

### Affected packages

- `datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python313Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python314Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
Affected package maintainers: cc @Tochiaha

## [CVE-2026-54690](https://nvd.nist.gov/vuln/detail/CVE-2026-54690)

**8.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**datamodel-code-generator vulnerable to SSRF via JSON-Schema `$ref` to HTTP URL (silent by default)**
datamodel-code-generator generates Pydantic v2 models, dataclasses, TypedDict, and msgspec.Struct from OpenAPI, JSON Schema, GraphQL, Avro, Protobuf, and raw JSON, YAML, or CSV. From 0.9.1 until 0.61.0, datamodel-code-generator silently dereferences attacker-controlled JSON Schema $ref HTTP or HTTPS URLs in src/datamodel_code_generator/parser/jsonschema.py through _get_ref_body, and the --allow-remote-refs gate can warn instead of blocking, allowing server-side request forgery through src/datamodel_code_generator/http.py. This issue is fixed in version 0.61.0.

### References

- [https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-954p-556p-r752](https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-954p-556p-r752) (`x_refsource_CONFIRM`)
- [https://github.com/koxudaxi/datamodel-code-generator/commit/5fdba4a09f2d7a9996a504975b7ef7d63e3715bb](https://github.com/koxudaxi/datamodel-code-generator/commit/5fdba4a09f2d7a9996a504975b7ef7d63e3715bb) (`x_refsource_MISC`)
- [https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.61.0](https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.61.0) (`x_refsource_MISC`)

### Affected packages

- `datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python313Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python314Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
Affected package maintainers: cc @Tochiaha

## [CVE-2026-54653](https://nvd.nist.gov/vuln/detail/CVE-2026-54653)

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

**`datamodel-code-generator` vulnerable to code injection in via attacker-controlled `default_factory` schema field**
datamodel-code-generator generates Pydantic v2 models, dataclasses, TypedDict, and msgspec.Struct from OpenAPI, JSON Schema, GraphQL, Avro, Protobuf, and raw JSON, YAML, or CSV. From  0.17.0 until 0.60.2, datamodel-code-generator preserves attacker-controlled default_factory values in src/datamodel_code_generator/parser/jsonschema.py through JsonSchemaObject.init and get_field_extras and emits them into Field(default_factory=...) or field(default_factory=...), allowing Python expression execution when the generated model is imported. This issue is fixed in version 0.60.2.

### References

- [https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-386q-5hp3-95m9](https://github.com/koxudaxi/datamodel-code-generator/security/advisories/GHSA-386q-5hp3-95m9) (`x_refsource_CONFIRM`)
- [https://github.com/koxudaxi/datamodel-code-generator/commit/17fc235e234cbcfaaadef8c74cb72c9687db0d1d](https://github.com/koxudaxi/datamodel-code-generator/commit/17fc235e234cbcfaaadef8c74cb72c9687db0d1d) (`x_refsource_MISC`)
- [https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.60.2](https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.60.2) (`x_refsource_MISC`)

### Affected packages

- `datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python313Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
- `python314Packages.datamodel-code-generator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.datamodel-code-generator+in%3Atitle+-%3E+in%3Atitle))
  - 0.55.0@nixos-26.05
  - 0.55.0@nixos-unstable
Affected package maintainers: cc @Tochiaha

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546984
