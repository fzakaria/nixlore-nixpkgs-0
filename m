From: "LaurenPyne" <LaurenPyne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lycheeslicer: register lycheeslicer URI scheme
Date: Sun, 02 Aug 2026 07:47:04 +0000
Message-ID: <548348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548348
X-GitHub-Login: LaurenPyne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Register the `lycheeslicer://` URI scheme in the desktop entry.

Lychee Slicer uses browser-based authentication and returns to
the desktop application via a `lycheeslicer://` callback. The
desktop file currently only registers `model/stl`, so desktop
environments are unable to dispatch the callback to the
application.

Adding the missing `x-scheme-handler/lycheeslicer` MIME type
allows authentication to complete successfully.

## Testing

- Built and installed the package.
- Verified browser login opens normally.
- Before this change, GNOME reported that no application was
  available to handle `lycheeslicer://` links and login could
  not complete.
- After adding the URI handler, authentication completes and
  returns successfully to Lychee Slicer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/548348
base-commit: 147035d19ee1f3974008f36c46df3201e4ea79e2
