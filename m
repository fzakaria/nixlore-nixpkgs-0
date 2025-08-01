From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lib.modules: Make _module.args evaluation explicit in trace
Date: Fri, 01 Aug 2025 19:49:01 +0000
Message-ID: <430204.patch.3d15b12d8f7a@nixpkgs.nixlore.dev>
In-Reply-To: <430204@nixpkgs.nixlore.dev>
References: <430204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430204/commits/3d15b12d8f7acd0764a3cf08a2b3b58db4449a26
X-GitHub-Login: 49016
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index d723bf1656f2..dc4513da8e0a 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -652,7 +652,13 @@ let
       # evaluation of the option.
       context = name: ''while evaluating the module argument `${name}' in "${key}":'';
       extraArgs = mapAttrs (
-        name: _: addErrorContext (context name) (args.${name} or config._module.args.${name})
+        name: _:
+        addErrorContext (context name) (
+          args.${name} or (addErrorContext
+            "noting that argument `${name}` is not externally provided, so querying `_module.args` instead, requiring `config`"
+            config._module.args.${name}
+          )
+        )
       ) (functionArgs f);
 
       # Note: we append in the opposite order such that we can add an error
