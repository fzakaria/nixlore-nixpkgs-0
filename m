From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] knot-resolver-manager_6: include `watchdog`
Date: Mon, 09 Mar 2026 22:53:22 +0000
Message-ID: <498379.patch.2b887938c2de@nixpkgs.nixlore.dev>
In-Reply-To: <498379@nixpkgs.nixlore.dev>
References: <498379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498379/commits/2b887938c2de5cfc4368e0e104da7aba7fb515c2
X-GitHub-Login: dwoffinden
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
