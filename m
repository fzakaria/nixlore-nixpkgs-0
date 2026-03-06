From: "jlp237" <jlp237@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: healthchecks 4.0: ping endpoint broken due to Django version mismatch (needs 6.0, has 5.2)
Date: Fri, 06 Mar 2026 17:32:54 +0000
Message-ID: <497279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497279
X-GitHub-Login: jlp237
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The `healthchecks` package (version 4.0) is broken on `nixos-unstable`. The ping endpoint returns HTTP 500 on every request.

## Root cause

Healthchecks 4.0's `requirements.txt` specifies `Django==6.0.1`, but the nixpkgs package provides Django 5.2.11:

```
# /nix/store/...-healthchecks-4.0/opt/healthchecks/requirements.txt
Django==6.0.1

# Actual Django version installed:
Django 5.2.11
```

This causes a `FieldError` when the ping endpoint tries to save, because Django 5.2 handles `F()` expressions differently than Django 6.0.

## Traceback

```
django.core.exceptions.FieldError: Cannot resolve keyword 'n_pings' into field.
Choices are: body_raw, created, exitstatus, id, kind, method, n, object_size,
owner, owner_id, remote_addr, rid, scheme, ua
```

The issue is in `hc/api/models.py` line 520-526:
```python
self.n_pings = models.F("n_pings") + 1
# ...
self.save()

ping = Ping(owner=self)
ping.n = self.n_pings  # Still an F() expression, not an int
# ...
ping.save()  # Crashes: F("n_pings") resolved against Ping model
```

In Django 6.0 this works (F-expression handling changed). In Django 5.2 it does not.

## Same issue reported upstream

https://github.com/healthchecks/healthchecks/issues/1258 — upstream confirmed it's a dependency version mismatch.

## Fix

Update the Django dependency in the healthchecks package to 6.0.x to match `requirements.txt`.

## Metadata

- nixpkgs channel: `nixos-unstable`
- nixpkgs commit: `80bdc1e5` (2025-03-04)
- Package: `healthchecks` 4.0
- Django provided: 5.2.11
- Django required: 6.0.1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497279
