From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] docs/rl-2611: add notable changes for kavita
Date: Wed, 02 Sep 2026 01:01:00 +0000
Message-ID: <558963.patch.f0285a513b01@nixpkgs.nixlore.dev>
In-Reply-To: <558963@nixpkgs.nixlore.dev>
References: <558963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558963/commits/f0285a513b01afefa9e323ddece434fc2cb2df11
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* ack style guide -- https://github.com/NixOS/nixpkgs/pull/558963#pullrequestreview-5525048873
---
 doc/release-notes/rl-2611.section.md | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 910f5ced0e78..29536e1c9e4e 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -154,6 +154,15 @@
 - `services.mysql` now sets `root@localhost` authentication to `auth_socket` when used with `mysql` or `percona-server`.
   Existing deployments will also be adjusted if possible. See the [security advisory GHSA-6qxx-6rg8-c4p8](https://github.com/NixOS/nixpkgs/security/advisories/GHSA-6qxx-6rg8-c4p8) for more information.
 
+- Usability of `services.kavita` has been improved:
+  - Managing secrets or credentials within `services.kavita` has been improved to allow users to load more than 1 secret into the service with
+    `services.kavita.credentials`.
+  - `services.kavita.tokenKeyFile` has been renamed to `services.kavita.settings.TokenKey` and accepts a string. The value of
+    `services.kavita.settings.TokenKey` should be updated with placeholder text, such as `@token_key@`; and re-defined in `services.kavita.credentials`.
+    Refer to module documentation for more information.
+  - `services.kavita` now properly links default e-mail templates from upstream. If there are existing files in `EmailTemplates` directory, default
+    e-mail templates will not be symlinked.
+
 - `sqlitestudio` has been renamed to `letos` to reflect upstream changes. See [Letos: Name rebranding](https://github.com/pawelsalawa/letos/issues/5441) for more information.
 
 - The Dank Linux suite has been renamed to [Dux Labs](https://duxlabs.dev) and updated to v2.0.0. The packages have been renamed to match upstream:
