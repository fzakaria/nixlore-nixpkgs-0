From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: livebook: security issues < 0.19.9
Date: Thu, 06 Aug 2026 06:52:19 +0000
Message-ID: <549775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549775
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2354)

## [CVE-2026-66297](https://nvd.nist.gov/vuln/detail/CVE-2026-66297)

**5.0 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:H/UI:A/VC:N/VI:N/VA:N/SC:H/SI:H/SA:H
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): High (H)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): High (H)
- Subsequent System Impact Integrity (SI): High (H)
- Subsequent System Impact Availability (SA): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): High (H)
- Modified Subsequent System Impact Integrity (MSI): High (H)
- Modified Subsequent System Impact Availability (MSA): High (H)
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

**Unescaped deployment environment variables in generated setup commands**
Improper Neutralization of Special Elements used in an OS Command (OS Command Injection) vulnerability in livebook-dev livebook allows command injection into generated deployment setup commands.

LivebookWeb.Hub.Teams.DeploymentGroupAgentComponent.docker_instructions/2 and LivebookWeb.Hub.Teams.DeploymentGroupAgentComponent.fly_instructions/4 in lib/livebook_web/live/hub/teams/deployment_group_agent_component.ex interpolate deployment group environment variable values into the generated Docker and Fly.io setup commands without shell escaping. The values originate from the deployment group configuration and reach the sinks through Livebook.Hubs.Dockerfile.online_docker_info/3.

Both sinks place the value inside a double-quoted shell word, so a value containing a command substitution such as $(...) or backticks is evaluated by the shell without any need to break out of the quoting, and a literal double quote terminates the quoted word and allows arbitrary further tokens. The generated command is displayed in the Livebook web interface with a copy button, so a user who copies it and runs it without reviewing it first executes the injected commands on their own machine, under their own account.

An attacker requires privileges sufficient to set deployment group environment variables, while the resulting code execution occurs on the machine of whoever runs the generated command. The Kubernetes instructions are not affected, because they render the same values into a YAML manifest with escaping rather than into a shell command.

This issue affects livebook: from 0.13.0 before 0.18.7 and from 0.19.0 before 0.19.9.

### References

- https://github.com/livebook-dev/livebook/security/advisories/GHSA-qpjc-w5mm-73mj (`vendor-advisory`, `related`)
- https://cna.erlef.org/cves/CVE-2026-66297.html (`related`)
- https://osv.dev/vulnerability/EEF-CVE-2026-66297 (`related`)
- https://github.com/livebook-dev/livebook/commit/b2a8416d149043132fe5a14ed611e0fefc9dc9cd (`patch`)
- https://github.com/livebook-dev/livebook/commit/0c2487326bbb37cb1eb43bb2f76eb93ad9f8fd6b (`patch`)
- https://github.com/livebook-dev/livebook/commit/f8fe9c62cb8bfc1dd0ccda4ea4a57c5e91563c85 (`patch`)

### Affected packages

- `livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beam27Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam27Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beam28Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam28Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beam29Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam29Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beamMinimal27Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal27Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beamMinimal28Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal28Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beamMinimal29Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal29Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
Affected package maintainers: cc @phanirithvij, @ethancedwards8, @ankhers, @happysalada, @DianaOlympos, @scvalex, @gleber, @adamcstephens, @eljamm, @Prince213, @yurrriq, @minijackson, @Munksgaard

## [CVE-2026-66885](https://nvd.nist.gov/vuln/detail/CVE-2026-66885)

**6.8 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:A/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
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

**Livebook Teams identity callback lacks state binding, allowing login CSRF**
Cross-Site Request Forgery (CSRF) vulnerability in livebook-dev livebook allows an attacker to authenticate a victim's browser session under the attacker's own Livebook Teams identity.

When Livebook is configured to use Livebook Teams for identity, Livebook.ZTA.LivebookTeams.handle_request/4 in lib/livebook/zta/livebook_teams.ex handles the OAuth-style callback carrying a teams_identity marker and a code parameter. The clause exchanges that code for an access token and writes the token into the browser session without verifying any value that ties the callback to the browser session that started the login. No state or nonce is generated when the flow is initiated: Livebook.Teams.Requests.create_auth_request/1 in lib/livebook/teams/requests.ex sends an empty request body, so no per-attempt value is ever registered, and the callback clause has nothing to compare against.

An attacker who holds membership in the same Livebook Teams organisation as the target instance can therefore begin the login flow themselves, retain the resulting authorization code without redeeming it, and induce a victim to open a crafted URL carrying that code. The victim's browser completes the exchange and the resulting session is bound to the attacker's identity rather than the victim's. The victim is not required to hold any particular privilege, and no credential belonging to the victim is involved. The vulnerability does not allow the attacker to authenticate as the victim.

The consequence is that a user believes they are working in their own authenticated session while they are in fact operating as another identity. Work performed in that session is attributed to the attacker's account, and secrets, uploaded data, or notebook results the victim produces are exposed to the attacker rather than kept in the victim's own account. The authorization code must be redeemed within a short window after the login flow begins, which constrains the timing of the attack but not its feasibility.

This issue affects livebook: from 0.15.0 before 0.18.7 and from 0.19.0 before 0.19.9.

### References

- https://github.com/livebook-dev/livebook/security/advisories/GHSA-pvvw-28fw-c6fg (`vendor-advisory`, `related`)
- https://cna.erlef.org/cves/CVE-2026-66885.html (`related`)
- https://osv.dev/vulnerability/EEF-CVE-2026-66885 (`related`)
- https://github.com/livebook-dev/livebook/commit/21c16168263275541a6e076d0c31852c40e09a18 (`patch`)
- https://github.com/livebook-dev/livebook/commit/33a052daa386c4ce08a9c39a07fc90f353ff6a51 (`patch`)
- https://github.com/livebook-dev/livebook/commit/6ed2e213e9d5a19a70d7fcad5a8d616622cd2084 (`patch`)

### Affected packages

- `livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beam27Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam27Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beam28Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam28Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beam29Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam29Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beamMinimal27Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal27Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beamMinimal28Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal28Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beamMinimal29Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal29Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
Affected package maintainers: cc @phanirithvij, @ethancedwards8, @ankhers, @happysalada, @DianaOlympos, @scvalex, @gleber, @adamcstephens, @eljamm, @Prince213, @yurrriq, @minijackson, @Munksgaard

## [CVE-2026-68746](https://nvd.nist.gov/vuln/detail/CVE-2026-68746)

**7.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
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

**Livebook Teams identity check fails open when the deployment group is unresolvable, allowing unauthenticated access**
Not Failing Securely ('Failing Open') vulnerability in livebook-dev livebook allows an unauthenticated network client to obtain full access to a Livebook server that enforces identity through Livebook Teams.

A Livebook Agent or App Server connected to Livebook Teams caches the identifier of the deployment group it belongs to, and resolves that identifier against a locally cached list of deployment groups on every request in order to decide whether Teams identity enforcement is active. Livebook.Hubs.TeamClient.handle_call/3 in lib/livebook/hubs/team_client.ex does not distinguish a deployment group that could not be resolved from one that was resolved with identity enforcement switched off: the clause matches only the case where a group was found with enforcement enabled, and falls through to a catch-all that reports enforcement as switched off for everything else. The two neighbouring functions that decide user and application access resolve the same identifier and treat the same unresolved result as a denial.

When the identity status is reported as switched off, Livebook.ZTA.LivebookTeams.authenticate/3 in lib/livebook/zta/livebook_teams.ex returns empty identity metadata and allows the request to continue instead of halting it. LivebookWeb.UserPlug.build_current_user/3 merges that empty metadata into a newly built user, whose access type defaults to full access, and LivebookWeb.AuthPlug.authorized?/1 grants access to any user holding full access.

The cached identifier becomes unresolvable when the deployment group it refers to is deleted while the agent is not connected to receive the change, most concretely when a deployment group is deleted during the window in which an agent is disconnected or reconnecting. The client removes the group from its cached list without clearing the identifier that refers to it. Any client able to reach the affected server over the network is then granted the same access as a fully privileged member of the organisation, including the ability to read notebooks and configured secrets, execute code on the server's runtime, and disrupt its operation.

This issue affects livebook: from 0.19.7 before 0.19.9.

### References

- https://github.com/livebook-dev/livebook/security/advisories/GHSA-74j5-6grg-g6wj (`vendor-advisory`, `related`)
- https://cna.erlef.org/cves/CVE-2026-68746.html (`related`)
- https://osv.dev/vulnerability/EEF-CVE-2026-68746 (`related`)
- https://github.com/livebook-dev/livebook/commit/d374e90647edbb00286bfee9182c0161d29a8e07 (`patch`)
- https://github.com/livebook-dev/livebook/commit/d6d0dfa746b172540442852f74de4a9deacc433b (`patch`)
- https://github.com/livebook-dev/livebook/commit/2d3a2c710c880abd24a2bc888d3cf5239d98cf72 (`patch`)

### Affected packages

- `livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beam27Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam27Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beam28Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam28Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beam29Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam29Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beamMinimal27Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal27Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beamMinimal28Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal28Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beamMinimal29Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal29Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
Affected package maintainers: cc @phanirithvij, @ethancedwards8, @ankhers, @happysalada, @DianaOlympos, @scvalex, @gleber, @adamcstephens, @eljamm, @Prince213, @yurrriq, @minijackson, @Munksgaard

## [CVE-2026-66881](https://nvd.nist.gov/vuln/detail/CVE-2026-66881)

**7.0 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:A/VC:N/VI:H/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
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

**Path traversal in imported file_entries name allows arbitrary file write via URL-type entry download**
Relative Path Traversal vulnerability in livebook-dev livebook allows an attacker-authored notebook to write a file with attacker-controlled content to an arbitrary path.

A .livemd notebook can declare file_entries metadata, each entry carrying a name. Every path that creates a file entry through the user interface validates that name with Livebook.Notebook.validate_file_entry_name/2, which requires a flat filename of alphanumerics, dashes, underscores and dots, ending in an extension. The import path does not: Livebook.LiveMarkdown.Import.file_entry_metadata_to_attrs/1 in lib/livebook/live_markdown/import.ex takes the name verbatim from the notebook source.

For a URL-type file entry, Livebook.Session.file_entry_cache_file/2 in lib/livebook/session.ex resolves that name beneath the session's temporary directory without checking that the result stays inside it, and Livebook.FileSystem.Utils.resolve_unix_like_path/2 collapses parent-directory segments while clamping only at the filesystem root. When the entry's content is requested and no cached copy exists, Livebook fetches the entry's URL and writes the response body to the resolved path, creating parent directories as needed. The attacker therefore controls both the destination and the contents of the written file, which may land anywhere the Livebook process can write. The same missing containment check is present in Livebook.Session.to_attachment_file_entry/2.

A victim who opens an attacker-supplied notebook and causes the entry to be fetched triggers the write within their own authenticated session; the attacker needs no account on the target instance. URL-type entries are also not placed under notebook stamping quarantine on import, so no warning is shown.

This issue affects livebook: from 0.11.0 before 0.18.7 and from 0.19.0 before 0.19.9.

### References

- https://github.com/livebook-dev/livebook/security/advisories/GHSA-r4h8-2xpq-v48g (`vendor-advisory`, `related`)
- https://cna.erlef.org/cves/CVE-2026-66881.html (`related`)
- https://osv.dev/vulnerability/EEF-CVE-2026-66881 (`related`)
- https://github.com/livebook-dev/livebook/commit/1443dd23df6e7b9203b6797f0695a807aeb81dde (`patch`)
- https://github.com/livebook-dev/livebook/commit/acf4cb8c0c79b89c795b180f061be7de2d8b5aa9 (`patch`)
- https://github.com/livebook-dev/livebook/commit/50f86982ebf36c22abeb379b55ec0f2859c83bb9 (`patch`)

### Affected packages

- `livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beam27Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam27Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beam28Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam28Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beam29Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam29Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beamMinimal27Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal27Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beamMinimal28Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal28Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beamMinimal29Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal29Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
Affected package maintainers: cc @phanirithvij, @ethancedwards8, @ankhers, @happysalada, @DianaOlympos, @scvalex, @gleber, @adamcstephens, @eljamm, @Prince213, @yurrriq, @minijackson, @Munksgaard

## [CVE-2026-66298](https://nvd.nist.gov/vuln/detail/CVE-2026-66298)

**8.6 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:A/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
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

**JS-view sandboxed output can synthesize keyboard events to trigger unconfirmed global shortcuts**
Origin Validation Error vulnerability in livebook-dev livebook allows untrusted notebook output JavaScript to trigger session-wide keyboard shortcuts, including forced evaluation of all cells and runtime restart.

Livebook's JS-view feature renders notebook-defined JavaScript inside a sandboxed, cross-origin iframe specifically because that JavaScript is untrusted. The trusted iframe shell in iframe/priv/static/iframe/v5.html forwards every keydown event fired in its own window to the parent page without consulting Event.isTrusted, so an event synthesized by the untrusted script through window.dispatchEvent is forwarded exactly as a genuine keystroke would be. The parent-side relay in assets/js/hooks/js_view.js reconstructs and re-dispatches it on the live page with no further validation, and because assets/js/hooks/session.js registers the global shortcut handler on the document in the capture phase, that handler acts on the replicated event regardless of how it was produced.

Sandboxed output JavaScript can therefore drive Livebook's session-wide keyboard shortcuts. Two of them reach LivebookWeb.SessionLive and execute immediately with no confirmation: the shortcut for queueing full evaluation runs every cell in the notebook, and the shortcut for reconnecting the runtime disconnects and reconnects it, discarding in-memory state. A third shortcut deletes the focused cell behind a confirmation dialog that the user can permanently dismiss, after which it too executes silently.

Forced full evaluation is the significant consequence, because it causes the notebook's own Elixir code to run without the user choosing to evaluate anything. A user who merely opens a notebook obtained from a third party, or reached from published documentation, can have its code executed on their runtime. Livebook also mirrors cell outputs to every connected client, so a malicious output triggers in a collaborator's browser as soon as it renders.

This issue affects livebook: from 0.5.0 before 0.18.7 and from 0.19.0 before 0.19.9.

### References

- https://github.com/livebook-dev/livebook/security/advisories/GHSA-68c2-prqg-x62g (`vendor-advisory`, `related`)
- https://cna.erlef.org/cves/CVE-2026-66298.html (`related`)
- https://osv.dev/vulnerability/EEF-CVE-2026-66298 (`related`)
- https://github.com/livebook-dev/livebook/commit/296318ffdfa6e5ed7b18ad8d5a5b2af90f3cd728 (`patch`)
- https://github.com/livebook-dev/livebook/commit/a552ce8f99ad348ea37061394dc950a0cebdb33e (`patch`)
- https://github.com/livebook-dev/livebook/commit/5980e5c6b71036806b3bf54101eb1d6c0f50f19c (`patch`)

### Affected packages

- `livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beam27Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam27Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beam28Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam28Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beam29Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam29Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beamMinimal27Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal27Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beamMinimal28Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal28Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
- `beamMinimal29Packages.livebook` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beamMinimal29Packages.livebook+in%3Atitle+-%3E+in%3Atitle))
  - 0.19.8@nixos-26.05
  - 0.19.8@nixos-unstable
Affected package maintainers: cc @phanirithvij, @ethancedwards8, @ankhers, @happysalada, @DianaOlympos, @scvalex, @gleber, @adamcstephens, @eljamm, @Prince213, @yurrriq, @minijackson, @Munksgaard

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549775
