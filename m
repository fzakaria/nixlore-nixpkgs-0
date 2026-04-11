From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Authentication on Streaming gRPC Replication Endpoint
Date: Sat, 11 Apr 2026 08:52:28 +0000
Message-ID: <508900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508900
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5724](https://nvd.nist.gov/vuln/detail/CVE-2026-5724)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1070)
- affected package maintainers: cc @jpds

## Description

The frontend gRPC server's streaming interceptor chain did not include the authorization interceptor. When a ClaimMapper and Authorizer are configured, unary RPCs enforce authentication and authorization, but the streaming AdminService/StreamWorkflowReplicationMessages endpoint accepted requests without credentials. This endpoint is registered on the same port as WorkflowService and cannot be disabled independently. An attacker with network access to the frontend port could open the replication stream without authentication. Data exfiltration is possible, but  only when a configured replication target is correctly configured and the attacker has knowledge of the cluster configuration, as the history service validates cluster IDs and peer membership before returning replication data.

Temporal Cloud is not affected.

## References

- https://github.com/temporalio/temporal/releases/tag/v1.29.6 (`patch`)
- https://github.com/temporalio/temporal/releases/tag/v1.30.4 (`patch`)
- https://github.com/temporalio/temporal/releases/tag/v1.28.4 (`patch`)

Affected packages
- `temporal` (1.29.4@nixos-25.11, 1.30.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508900
