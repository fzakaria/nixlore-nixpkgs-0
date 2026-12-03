From: "foegra" <foegra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] k3s: replace removed Longhorn Kyverno example with CEL policies
Date: Thu, 03 Dec 2026 21:59:31 +0000
Message-ID: <597227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597227
X-GitHub-Login: foegra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Longhorn section documented a legacy `kyverno.io/v1` `ClusterPolicy`. Kyverno 1.20.0
removed the legacy policy engine (kyverno/kyverno#18164, #18265), so that example no longer
enforces anything - it fails silently, which on NixOS means Longhorn's containers keep the
wrong `PATH`.

A straight port to a CEL `MutatingPolicy` is not enough: a policy matching exactly `v1/pods`
gets autogen enabled by default, and autogen rewrites `applyConfiguration` expressions but not
`jsonPatch` expressions (kyverno/kyverno#18518). The generated controller rule evaluates
`object.spec.containers` against a Job and fails with `no such key: containers`; because
`failurePolicy` defaults to `Fail`, the object is denied.

That is not theoretical: this exact port blocked Longhorn's nightly backup Job for 20 days in
a cluster here (no backups reached object storage between 2026-11-14 and 2026-12-03), with no
pods, no logs and only a short-lived `FailedCreate` event to show for it.

This replaces the example with two policies - Pods (autogen explicitly disabled) and Jobs
(pod-template paths) - both with `failurePolicy: Ignore`, and explains why the two must not be
merged back into one. Verified end to end on k3s + Kyverno 1.20.0 + Longhorn 1.12.2: the backup
Job is admitted, its pod template carries the `envFrom`, and a full backup cycle completed.

Docs only, no rebuild impact.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597227
base-commit: 9cd6f0d7688e10bac3f25352c1f45d445298fc1c
