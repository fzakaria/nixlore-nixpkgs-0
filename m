From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/30] lib/contracts: add `defaultProviderName`
Date: Fri, 03 Apr 2026 16:53:56 +0000
Message-ID: <506343.patch.93d16992e4c0@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/93d16992e4c0f5f900397d01e19a8e8fda242a22
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`contracts.<type>.defaultProvider` is a reference to the option of a provider, for example `config.contracts.fileSecrets.providers.hardcoded-secret`. The new option `contracts.<type>.defaultProviderName` selects the provider by its name in `providers`, for example `"hardcoded-secret"`, and sets the default of `defaultProvider`. Its type is an enum of the names in `providers`, thus an incorrect name gives an error.

Assisted-by: Claude:claude-opus-5-5
---
 lib/contracts/module.nix                          | 15 ++++++++++++++-
 lib/tests/modules.sh                              |  1 +
 .../contracts-mkprovidertype-unknown-name.nix     |  4 ++++
 lib/tests/modules/contracts-mkprovidertype.nix    |  3 ++-
 nixos/doc/manual/development/contracts.md         | 12 +++++++++++-
 5 files changed, 32 insertions(+), 3 deletions(-)
 create mode 100644 lib/tests/modules/contracts-mkprovidertype-unknown-name.nix

diff --git a/lib/contracts/module.nix b/lib/contracts/module.nix
index 7e74937cafb0..a0133c4c057d 100644
--- a/lib/contracts/module.nix
+++ b/lib/contracts/module.nix
@@ -242,12 +242,25 @@ in
                     description = ''
                       The provider that gets the requests, one of `providers`.
                       To send an entry to a different provider, set `instances`.
+                      To select the provider by its name, set `defaultProviderName`.
                     '';
-                    default = null;
+                    default =
+                      if config.defaultProviderName == null then null else config.providers.${config.defaultProviderName};
+                    defaultText = lib.literalMD "the provider in `providers` with the name `defaultProviderName`, or `null`";
                     type = types.nullOr providerRefType;
                     example = lib.literalExpression "config.contracts.fileSecrets.providers.hardcoded-secret";
                   };
 
+                  defaultProviderName = mkOption {
+                    description = ''
+                      The name of the provider in `providers` that gets the requests.
+                      This sets the default of `defaultProvider`.
+                    '';
+                    default = null;
+                    type = types.nullOr (types.enum (lib.attrNames config.providers));
+                    example = "hardcoded-secret";
+                  };
+
                   instances = mkOption {
                     description = ''
                       For each entry in `want`, at the same path,
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index e257b5a865b0..6c80b1bb9770 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -488,6 +488,7 @@ checkConfigOutput '^6$' config.increment.direct.response.value ./contracts-mkpro
 checkConfigOutput '^21$' config.locate.a.b.response.value ./contracts-mkprovidertype.nix
 checkConfigOutput '^"b locate.a.b"$' config.locate.a.b.response.text ./contracts-mkprovidertype.nix
 checkConfigOutput '^"postgresql://db.example.com:5432"$' config.contracts.connection.results.app.db.url ./contracts-mkprovidertype.nix
+checkConfigError 'defaultProviderName. is not of type .null or value "urlbuilder"' config.contracts.connection.results.app.db.url ./contracts-mkprovidertype.nix ./contracts-mkprovidertype-unknown-name.nix
 checkConfigError 'is not of type .signed integer.' config.contracts.number.results.app.x.value ./contracts-mkprovidertype.nix ./contracts-mkprovidertype-wrong-request.nix
 checkConfigError "set .fulfill. or .fulfill'., not the two" config.both.x.request.value ./contracts-mkprovidertype.nix ./contracts-mkprovidertype-two-fulfill.nix
 
diff --git a/lib/tests/modules/contracts-mkprovidertype-unknown-name.nix b/lib/tests/modules/contracts-mkprovidertype-unknown-name.nix
new file mode 100644
index 000000000000..8153abc1d4de
--- /dev/null
+++ b/lib/tests/modules/contracts-mkprovidertype-unknown-name.nix
@@ -0,0 +1,4 @@
+{ lib, ... }:
+{
+  contracts.connection.defaultProviderName = lib.mkForce "missing";
+}
diff --git a/lib/tests/modules/contracts-mkprovidertype.nix b/lib/tests/modules/contracts-mkprovidertype.nix
index 3de1e33200dc..80c73f1843a3 100644
--- a/lib/tests/modules/contracts-mkprovidertype.nix
+++ b/lib/tests/modules/contracts-mkprovidertype.nix
@@ -114,7 +114,8 @@ in
         contract = [ ];
       };
       contracts.number.defaultProvider = config.contracts.number.providers.increment;
-      contracts.connection.defaultProvider = config.contracts.connection.providers.urlbuilder;
+      # Select the provider by its name.
+      contracts.connection.defaultProviderName = "urlbuilder";
 
       contracts.number.want.app.x.request.value = 10;
       contracts.number.want.app.db.primary.request.value = 20;
diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index d292ed2d450e..c65084ddf0ab 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -220,6 +220,8 @@ For each contract type, [](#opt-contracts) sends the requests of consumers to a
 - `contracts.<type>.providers.<provider>`: where to find the *provider option*, the option of the provider that has an entry for each request that the provider fulfills, at the same path as in `want`.
   `module` is the options of the provider, and `contract` is the path of the provider option in `module`.
 - `contracts.<type>.defaultProvider`: the provider that gets the requests, one of `providers`.
+- `contracts.<type>.defaultProviderName`: the name of the provider in `providers` that gets the requests.
+  This sets the default of `defaultProvider`.
 - `contracts.<type>.instances.<consumer>.<option>`: the provider that gets the entry at the same path in `want`.
   The default is `defaultProvider`.
 - `contracts.<type>.providerRequests.<provider>`: the requests that a provider must fulfill.
@@ -302,7 +304,15 @@ Example, with the consumer from the example before and the provider `testing.har
 }
 ```
 
-To use a different provider, change `defaultProvider`, and set the options of that provider.
+Instead of `defaultProvider`, the user can set the name of the provider:
+
+```nix
+{
+  contracts.fileSecrets.defaultProviderName = "hardcoded-secret";
+}
+```
+
+To use a different provider, change `defaultProvider` or `defaultProviderName`, and set the options of that provider.
 
 To send one entry to a different provider, set `instances` at the path of the entry to that provider:
 
