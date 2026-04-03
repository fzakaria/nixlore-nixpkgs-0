From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .github/zizmor.yml: disable `secrets-outside-env` rule
Date: Fri, 03 Apr 2026 21:33:37 +0000
Message-ID: <506412.patch.569d179385cc@nixpkgs.nixlore.dev>
In-Reply-To: <506412@nixpkgs.nixlore.dev>
References: <506412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506412/commits/569d179385ccda4678bd7f11b5c6fbbe0e744bc2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new rule added in zizmor v1.23.0, this requires that secrets be used only in
a deployment environment.

We do not use environment secrets or deployments, and, per zizmor,
"environment secrets do not interact correctly with reusable workflows
unless the caller workflow uses `secrets: inherit`, which is itself flagged by"
the `secrets-inherit` rule.

(cherry picked from commit be5b19720df81062ab4b5c80e1ed558848a85954)
---
 .github/zizmor.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/zizmor.yml b/.github/zizmor.yml
index f1b71580ebca..b8bd704b9ff4 100644
--- a/.github/zizmor.yml
+++ b/.github/zizmor.yml
@@ -10,3 +10,5 @@
 rules:
   dangerous-triggers:
     disable: true
+  secrets-outside-env:
+    disable: true
