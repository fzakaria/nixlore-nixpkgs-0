From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.123.5 -> 2.1.4
Date: Wed, 24 Dec 2025 03:14:52 +0000
Message-ID: <472698.c3688522472@nixpkgs.nixlore.dev>
In-Reply-To: <472698@nixpkgs.nixlore.dev>
References: <472698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472698#issuecomment-3688522472
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch got the JS runners working:

```patch
--- package.nix	2025-12-23 22:42:57.740471347 -0400
+++ package.nix	2025-12-23 23:07:16.909240631 -0400
@@ -51,6 +51,7 @@
     libkrb5
     libmongocrypt
     libpq
+    python3
   ];
 
   buildPhase = ''
@@ -90,7 +91,9 @@
     mv {packages,node_modules} $out/lib/n8n
 
     makeWrapper $out/lib/n8n/packages/cli/bin/n8n $out/bin/n8n \
-      --set N8N_RELEASE_TYPE "stable"
+      --set N8N_RELEASE_TYPE "stable" \
+      --prefix PATH : ${lib.makeBinPath [ nodejs python3 ]}
+
 
     runHook postInstall
   '';
```

The python running still has a warning:

```
warn    Failed to start Python task runner in internal mode. because its virtual environment is missing from this system. Launching a Python runner in internal mode is intended only for debugging and is not recommended for production. Users are encouraged to deploy in external mode. See: https://docs.n8n.io/hosting/configuration/task-runners/#setting-up-external-mode { "scopes": ["task-runner"], "file": "task-runner-module.js", "function": "startInternalTaskRunners"}
```
