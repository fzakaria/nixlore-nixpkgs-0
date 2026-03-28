From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] knot-resolver-manager_6: include `watchdog`
Date: Sat, 28 Mar 2026 17:23:20 +0000
Message-ID: <504424.patch.9074d0d0c213@nixpkgs.nixlore.dev>
In-Reply-To: <504424@nixpkgs.nixlore.dev>
References: <504424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504424/commits/9074d0d0c21385e3c19a5f0be52e1fd677f25cb1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream it is listed as an optional python dependency, alongside
prometheus-client:
https://github.com/CZ-NIC/knot-resolver/blob/e16aea363f6d2ca39c8a3713f42f21297b72a078/pyproject.toml#L41

It is required when using `network.tls.watchdog=true` in the settings:
https://www.knot-resolver.cz/documentation/latest/config-network-server-tls.html#cmdoption-arg-files-watchdog

```
[ERROR]   stderr) Configuration validation error detected:
[ERROR]   stderr)         [/network/tls] 'files-watchdog' is enabled, but the required 'watchdog' dependency (optional) is not installed
```

(cherry picked from commit 2b887938c2de5cfc4368e0e104da7aba7fb515c2)
---
 pkgs/by-name/kn/knot-resolver-manager_6/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
index 890e71fdb362..e2c518e8c89e 100644
--- a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
@@ -44,6 +44,7 @@ python3Packages.buildPythonPackage {
     prometheus-client
     supervisor
     typing-extensions
+    watchdog
   ];
 
   # set up (additional) Lua dependencies
