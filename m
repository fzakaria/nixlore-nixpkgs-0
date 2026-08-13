From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apache-airflow: security issues < 3.3.1
Date: Thu, 13 Aug 2026 07:08:47 +0000
Message-ID: <552152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552152
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2398)

## [CVE-2026-58076](https://nvd.nist.gov/vuln/detail/CVE-2026-58076)

**Apache Airflow: Unguarded import_string() of airflow_exc_ser / base_exc_ser exception nodes in BaseSerialization.deserialize enables DAG-author RCE on Scheduler / API Server**
Apache Airflow's serialization layer reconstructed exception nodes by calling `import_string()` on a class name taken from the serialized blob and instantiating it with arguments from the same blob, with no restriction on what could be imported. An operator's `executor_config` reaches that branch, so a Dag author could place a value there that causes an arbitrary callable to be imported and invoked -- for example `subprocess.check_output`, or `builtins.eval` on the `builtins`-prefixed variant. The code runs in the **Scheduler**, which reconstructs serialized Dags in its normal loop with no request involved, and in the **API server**, on any authenticated read of the Dag such as `GET /api/v2/dags/{dag_id}/details`. Both are components the Airflow security model states must never execute Dag-author code, and both hold the metadata database credentials and the JWT signing secret. No non-default configuration is required. This is a **different sink from CVE-2026-33264**, which covered only the trigger branch of the same deserializer: deployments that upgraded in response to that advisory are still affected through the exception branch and must upgrade again. Users are advised to upgrade to apache-airflow 3.3.1 or later, which restricts the imported class to a subclass of `BaseException`.

### References

- https://github.com/apache/airflow/pull/68511 (`patch`)
- https://www.cve.org/CVERecord?id=CVE-2026-33264 (`related`)
- https://lists.apache.org/thread/t81p688t15jozxsng8521o60nh2kfsos (`vendor-advisory`)

### Affected packages

- `apache-airflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apache-airflow+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
Affected package maintainers: cc @taranarmo

## [CVE-2026-54183](https://nvd.nist.gov/vuln/detail/CVE-2026-54183)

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

**Apache Airflow: Airflow Variables were not masked in the UI for authenticated users**
Apache Airflow's secrets masker hides values stored under sensitive key names when they are displayed in the UI. The masker's recursion-depth limit did not descend into values nested inside a list, tuple, or set beyond that limit, so an Airflow Variable holding such a deeply-nested value was shown unmasked in the Variables UI. The exposure is limited to the UI: any authenticated user who can see the Variable in the UI can already read its full value through the Variables REST API, so this does not disclose data the user could not otherwise obtain — the masking is a shoulder-surfing defense for the UI, not an access-control boundary.

This is an incomplete-fix follow-up to CVE-2026-42358, whose fix made only the dictionary walk unbounded; lists, tuples, and sets beyond the depth limit remained unmasked in the UI. Deployments that applied the CVE-2026-42358 fix should also upgrade to address this residual case. Upgrade to apache-airflow 3.3.1 or later.

### References

- https://github.com/apache/airflow/pull/68422 (`patch`)
- https://www.cve.org/CVERecord?id=CVE-2026-42358 (`related`)
- https://lists.apache.org/thread/z5mrdq6c60f2wyx4cc64cj8nv0dxd9lo (`vendor-advisory`)

### Affected packages

- `apache-airflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apache-airflow+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
Affected package maintainers: cc @taranarmo

## [CVE-2026-65017](https://nvd.nist.gov/vuln/detail/CVE-2026-65017)

**Apache Airflow: Config API: team-scoped Celery broker secret disclosed to a Viewer (multi-team masking bypass)**
Apache Airflow's Config API did not mask team-scoped sensitive configuration values in multi-team deployments. When an administrator has enabled multi-team mode and exposed the Config API, an authenticated Viewer holding only configuration-read access — with no prior access to the secret — could read a team-scoped Celery broker URL, including its embedded credentials, in cleartext, while the equivalent global option was correctly masked. The secrets masker matched only base section and option names and did not normalize team-prefixed sections before the sensitivity check (CWE-200). This is a distinct masker bypass from CVE-2026-48828 and CVE-2026-48892: deployments that upgraded to apache-airflow 3.3.0 to address those issues remain affected by this team-scoped variant. Users are advised to upgrade to apache-airflow 3.3.1 or later, which normalizes team-scoped sections before masking.

### References

- https://github.com/apache/airflow/pull/70755 (`patch`)
- https://www.cve.org/CVERecord?id=CVE-2026-48828 (`related`)
- https://www.cve.org/CVERecord?id=CVE-2026-48892 (`related`)
- https://lists.apache.org/thread/kykn94kjf0tntx4wywtvjowh5bzdgf38 (`vendor-advisory`)

### Affected packages

- `apache-airflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apache-airflow+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
Affected package maintainers: cc @taranarmo

## [CVE-2026-67587](https://nvd.nist.gov/vuln/detail/CVE-2026-67587)

**Apache Airflow: DAG-author remote code execution on the Scheduler via a Serde `Callback` deserialization gadget**
Apache Airflow's Task SDK rebuilt a `Callback` object from serialized data by re-running its constructor, which imports the module named by the stored callback path. Because `SyncCallback` is itself an Airflow class it passes the default `allowed_deserialization_classes` allow-list, so tightening that setting does not help. A Dag author — who controls a task instance's `next_kwargs` through the task execution API — can therefore cause an arbitrary module to be imported inside the scheduler process, when the scheduler's `awaiting_input` timeout sweep deserializes that value. No non-default configuration is required; the sweep runs unconditionally. Versions before 3.3.0 are not affected: the class existed, but the scheduler sweep that reaches it did not. This is a separate code path from CVE-2026-58076 and CVE-2026-67260, which cover different gadgets reaching deserialization — applying either of those fixes does not address this one. Users are advised to upgrade to apache-airflow 3.3.1 or later.

### References

- https://github.com/apache/airflow/pull/70704 (`patch`)
- https://www.cve.org/CVERecord?id=CVE-2026-58076 (`related`)
- https://www.cve.org/CVERecord?id=CVE-2026-67260 (`related`)
- https://lists.apache.org/thread/o00ww4n69qojvsckb464dtwd2nhzy6t0 (`vendor-advisory`)

### Affected packages

- `apache-airflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apache-airflow+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
Affected package maintainers: cc @taranarmo

## [CVE-2026-68968](https://nvd.nist.gov/vuln/detail/CVE-2026-68968)

**Apache Airflow: Authorization bypass in the Backfill API through conflicting interpretations of the backfill id**
Apache Airflow's Backfill API authorized a request against a Dag id supplied by the caller whenever the `backfill_id` path segment failed to parse. The authorization dependency parsed it with `int()` while the route handler parsed it as pydantic's `NonNegativeInt`, which accepts values `int()` rejects (`1.0` coerces to `1`); FastAPI resolves dependencies before endpoint validation, so the two acted on different Dags. An authenticated user holding edit permission on any single Dag could therefore read, pause and cancel backfills belonging to any other Dag, including moving another Dag's queued runs to `failed`. No non-default configuration is required and backfill ids are sequential, so finding a target is trivial. Users are advised to upgrade to apache-airflow 3.3.1 or later, which parses the backfill id with the same type the routes declare.

### References

- https://github.com/apache/airflow/pull/70889 (`patch`)
- https://lists.apache.org/thread/f9zmw6xs5b4syhwzbl6fsxm4kf2632ol (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/08/12/12

### Affected packages

- `apache-airflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apache-airflow+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
Affected package maintainers: cc @taranarmo

## [CVE-2026-68970](https://nvd.nist.gov/vuln/detail/CVE-2026-68970)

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

**Apache Airflow: Values of a list-shaped Variable are not masked in task logs and the Rendered Templates UI**
Apache Airflow's Task SDK did not mask the contents of a Variable whose JSON value is a list, so secrets stored in that shape appeared in cleartext in task logs and in the Rendered Templates UI. Masking was applied only when the deserialized value was a string or a dict; a list at the top level matched neither and was returned unmasked. Any authenticated user able to read the logs or rendered templates of a task that references such a Variable could recover the values, with no special configuration required. This is the list-shaped counterpart of CVE-2026-59244, whose fix covered the dict case only, so deployments that upgraded in response to that advisory remain affected and must upgrade again. Users are advised to upgrade to apache-airflow 3.3.1 or later.

### References

- https://github.com/apache/airflow/pull/70891 (`patch`)
- https://www.cve.org/CVERecord?id=CVE-2026-59244 (`related`)
- https://lists.apache.org/thread/kkrlnbsk47oght4h38mcd3h2kcb8dt28 (`vendor-advisory`)

### Affected packages

- `apache-airflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apache-airflow+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
Affected package maintainers: cc @taranarmo

## [CVE-2026-68971](https://nvd.nist.gov/vuln/detail/CVE-2026-68971)

**Apache Airflow: Cross-team authorization bypass in the asset materialization and dag-run result endpoints**
Apache Airflow's asset materialization endpoint (`POST /api/v2/assets/{asset_id}/materialize`) and the XCom result check on `wait_dag_run_until_finished` authorized the target Dag without its team, unlike every other authorization site. A team-aware auth manager distinguishes a team-scoped Dag from a global one by that field -- the Keycloak auth manager, for example, checks the `DAG` resource instead of `DAG:<team>` -- so the team-scoped permission that should gate the request was never consulted. In a deployment running multi-team mode with a team-aware auth manager, an authenticated user in one team could trigger Dag runs belonging to another team, supplying their own `dag_run_id` and `conf`, and could read another team's XCom values. Deployments using the FAB auth manager are unaffected, as it has no multi-team support. Users are advised to upgrade to apache-airflow 3.3.1 or later, which resolves the Dag's team at both sites.

### References

- https://github.com/apache/airflow/pull/70893 (`patch`)
- https://lists.apache.org/thread/kfxqqwgojdjdnt6bxg3ord4y41y334fo (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/08/12/15

### Affected packages

- `apache-airflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apache-airflow+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
Affected package maintainers: cc @taranarmo

## [CVE-2026-68969](https://nvd.nist.gov/vuln/detail/CVE-2026-68969)

**Apache Airflow: Bulk Variable and Connection endpoints record secret values in the audit log in cleartext**
Apache Airflow wrote Variable values and Connection `extra` contents to the audit log in cleartext when they were submitted through the bulk endpoints (`PATCH /api/v2/variables` and `PATCH /api/v2/connections`). The audit-log masking recognised only top-level request fields, and a bulk request nests its entities two levels below, so no masking was applied to them. Any authenticated user with audit-log read access -- who need not hold Variables or Connections read at all -- could recover those secrets verbatim, and the Connection `extra` copy is stored unencrypted in the log while the connection table encrypts it. The Airflow UI's *Import Variables* action posts to this endpoint, so an ordinary operator import wrote every secret in the file to the log. This is a different code path from CVE-2026-50204: that fix shipped in 3.3.0 and covers the single-entity endpoints only, so deployments that upgraded in response to that advisory remain affected and must upgrade again. Users are advised to upgrade to apache-airflow 3.3.1 or later.

### References

- https://github.com/apache/airflow/pull/70890 (`patch`)
- https://www.cve.org/CVERecord?id=CVE-2026-50204 (`related`)
- https://lists.apache.org/thread/p3jr90jgp2brto4vwcrx680f3x11y70c (`vendor-advisory`)

### Affected packages

- `apache-airflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apache-airflow+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
Affected package maintainers: cc @taranarmo

## [CVE-2026-59244](https://nvd.nist.gov/vuln/detail/CVE-2026-59244)

**Apache Airflow: Secrets masker: `var.json` Variable values not masked in the Rendered Templates UI**
Apache Airflow's secrets masker did not mask `var.json` Variable values whose value is a dict in the Rendered Templates UI — the dict value failed an `isinstance(str)` guard — so a secret stored as a JSON Variable and referenced in a template via `var.json` was displayed in cleartext to any user with access to that task's Rendered Templates view. Users are advised to upgrade to apache-airflow 3.3.1 or later, which masks nested Variable values regardless of type.

### References

- https://github.com/apache/airflow/pull/68975 (`patch`)
- https://lists.apache.org/thread/fncod6vttfo5fvmfs3h9r8s2kmm9j1n6 (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/08/12/7

### Affected packages

- `apache-airflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apache-airflow+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
Affected package maintainers: cc @taranarmo

## [CVE-2026-67260](https://nvd.nist.gov/vuln/detail/CVE-2026-67260)

**7.3 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**Apache Airflow: DAG-author remote code execution on the Scheduler via awaiting_input next_kwargs deserialization**
Apache Airflow 3.3.0 moved human-in-the-loop tasks from the triggerer to a new `awaiting_input` task state swept by the scheduler. That sweep deserializes the task instance's `next_kwargs` without an allow-list, so a Dag author — who controls that value through the task execution API — can cause an arbitrary module import and object instantiation inside the scheduler process, or terminate the scheduler job. No non-default configuration is required: the sweep runs unconditionally every 15 seconds, and the default `allowed_deserialization_classes` setting does not cover this code path. Versions before 3.3.0 are not affected, because human-in-the-loop tasks deferred onto the triggerer instead. This is a different code path from CVE-2026-58076, which covers the same unguarded exception-node deserialization reached elsewhere — deployments that applied that fix must upgrade for this issue as well. Users are advised to upgrade to apache-airflow 3.3.1 or later.

### References

- https://github.com/apache/airflow/pull/70685 (`patch`)
- https://www.cve.org/CVERecord?id=CVE-2026-58076 (`related`)
- https://lists.apache.org/thread/vygr0fh82cjzjp5k4vtfmboxryvm3lyn (`vendor-advisory`)

### Affected packages

- `apache-airflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apache-airflow+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
Affected package maintainers: cc @taranarmo

## [CVE-2026-59242](https://nvd.nist.gov/vuln/detail/CVE-2026-59242)

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Apache Airflow: Arbitrary airflow.* class instantiation on the API server via the XCom deserialize endpoint**
Apache Airflow's XCom `GET /api/v2/{...}/xcomEntries/{key}?deserialize=true` endpoint passed a string-literal payload through `BaseXCom.deserialize_value` without the `_check_forbidden_xcom_keys` guard, allowing an authenticated API user with XCom write-and-read access to instantiate arbitrary `airflow.*` classes on the API server (CWE-502). An authenticated user who can write an XCom value and then read it back with `deserialize=true` triggers the unsafe instantiation. Users are advised to upgrade to apache-airflow 3.3.1 or later, which rejects reserved XCom serialization keys submitted as JSON string literals.

### References

- https://github.com/apache/airflow/pull/69378 (`patch`)
- https://lists.apache.org/thread/dm0520yhh4mn7qknyoh45r2w6c5qg2mg (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/08/12/6

### Affected packages

- `apache-airflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apache-airflow+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
Affected package maintainers: cc @taranarmo

## [CVE-2026-68076](https://nvd.nist.gov/vuln/detail/CVE-2026-68076)

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Apache Airflow: Connections test API: team-scope guard bypass resolves another team's environment Connection**
Apache Airflow's environment-variable secrets backend resolved a team-scoped Connection or Variable from the wrong team's scope. The guard meant to prevent this only ran when no team scope was supplied, and its pattern could not match a team name containing an underscore, which team names are allowed to contain. When the guard did not apply, the lookup fell through to an unconditional global read that resolved the stored `AIRFLOW_CONN__<TEAM>___<ID>` variable regardless of which team asked. In multi-team mode an authenticated user of one team could therefore have `POST /api/v2/connections/test` resolve another team's Connection and authenticate outward with that team's credentials; the endpoint uses the credentials rather than returning them. Exploitation requires `[core] multi_team` enabled, `[core] test_connection` set to `Enabled` (it ships `Disabled`), team-scoped secrets provisioned as environment variables in the API-server process, and knowledge of the encoded identifier. Redirecting the test at an attacker-controlled host is separately blocked. Users are advised to upgrade to apache-airflow 3.3.1 or later.

### References

- https://github.com/apache/airflow/pull/70736 (`patch`)
- https://github.com/apache/airflow/pull/70902 (`patch`)
- https://lists.apache.org/thread/v4mc51dgmrc1t82mhzsngsgzo2gxsf2l (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/08/12/11

### Affected packages

- `apache-airflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apache-airflow+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.2@nixos-26.05
  - 3.2.2@nixos-unstable
Affected package maintainers: cc @taranarmo

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552152
