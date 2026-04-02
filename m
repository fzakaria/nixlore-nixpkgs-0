From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.types.submoduleWith: prevent duplication from reimport
Date: Thu, 02 Apr 2026 23:46:34 +0000
Message-ID: <506165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506165
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some niche scenarios could see this module being added twice.

The internal module in `lib.modules.evalModules` has `key` set, just in case that happens.

However these do not, and they set values, leading to conflict errors in some niche scenarios such as when people try to export modules used in a submodule type by use of the moduleType argument

Generally, internal modules which set actual values or define options in nixpkgs already do this, and setting key can only de-duplicate the module, so this should have a VERY low chance of breaking anyone's configuration

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506165
base-commit: e4c4d5c08d26d52f3dd2120df750e5fd8bc5bd9b
