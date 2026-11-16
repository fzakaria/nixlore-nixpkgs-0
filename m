From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/python: suggest `overrideScope` for overriding library versions
Date: Mon, 16 Nov 2026 17:20:52 +0000
Message-ID: <589099.patch.9846d1c723c4@nixpkgs.nixlore.dev>
In-Reply-To: <589099@nixpkgs.nixlore.dev>
References: <589099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589099/commits/9846d1c723c43a8ceca0bc814dc464f38d793f08
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a useful escape hatch when applications require specific
versions of libraries in the Python package set they use that the
default `python3Packages` set doesn't provide.

See previous discussion in https://github.com/NixOS/nixpkgs/pull/588679.
---
 doc/languages-frameworks/python.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 6aedc1c5772a..701c0273ada4 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -2244,6 +2244,8 @@ The following rules are desired to be respected:
 * Only unversioned attributes (e.g. `pydantic`, but not `pydantic_1`) can be included in `dependencies`,
   since due to `PYTHONPATH` limitations we can only ever support a single version for libraries
   without running into duplicate module name conflicts.
+  Python applications may instead use `python3Packages.overrideScope`
+  to [override Python packages](#overriding-python-packages) and their versions for the whole Python package set.
 * The version restrictions of `dependencies` can be relaxed by [`pythonRelaxDepsHook`](#using-pythonrelaxdepshook).
 * Make sure the tests are enabled using for example [`pytestCheckHook`](#using-pytestcheckhook) and, in the case of
   libraries, are passing for all interpreters. If certain tests fail they can be
