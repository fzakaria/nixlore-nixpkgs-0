From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?A_new_API_endpoint_introduced_in_pretix_2025_that_is_=E2=80=A6?=
Date: Thu, 09 Apr 2026 07:22:08 +0000
Message-ID: <508210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508210
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5600](https://nvd.nist.gov/vuln/detail/CVE-2026-5600)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1016)

## Description

A new API endpoint introduced in pretix 2025 that is supposed to
return all check-in events of a specific event in fact returns all
check-in events belonging to the respective organizer. This allows an
API consumer to access information for all other events under the same
organizer, even those they should not have access to.

These records contain information on the time and result of every ticket scan as well as the ID of the matched ticket. Example:

{
  "id": 123,
  "successful": true,
  "error_reason": null,
  "error_explanation": null,
  "position": 321,
  "datetime": "2020-08-23T09:00:00+02:00",
  "list": 456,
  "created": "2020-08-23T09:00:00+02:00",
  "auto_checked_in": false,
  "gate": null,
  "device": 1,
  "device_id": 1,
  "type": "entry"
}

An unauthorized user usually has no way to match these IDs (position) back to individual people.

## References

- https://pretix.eu/about/en/blog/20260408-release-2026-3-1/

Affected packages
- `pretix` (2025.9.4@nixos-25.11, 2026.3.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508210
