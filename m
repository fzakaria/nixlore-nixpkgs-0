From: "Ketan Vijayvargiya" <vijayvar@amazon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ersatztv: 26.11.3 -> 26.11.6
Date: Sun, 01 Nov 2026 02:03:50 +0000
Message-ID: <581614.patch.6e1043e9caa7@nixpkgs.nixlore.dev>
In-Reply-To: <581614@nixpkgs.nixlore.dev>
References: <581614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581614/commits/6e1043e9caa7ee63f547af04807b651c15808c74
X-GitHub-Login: font44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ErsatzTV/legacy/releases/tag/v26.11.6

26.11.6 requires an X-Etv-Api-Key header on all requests under /api. The key
is generated on first start into api-secrets.json in the config folder, so the
NixOS test now reads it from there.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/ersatztv.nix                 |  24 ++-
 pkgs/by-name/er/ersatztv/nuget-deps.json | 199 ++++++++++++-----------
 pkgs/by-name/er/ersatztv/package.nix     |   4 +-
 3 files changed, 128 insertions(+), 99 deletions(-)

diff --git a/nixos/tests/ersatztv.nix b/nixos/tests/ersatztv.nix
index 12a41e19c9aa..5857e7bb1800 100644
--- a/nixos/tests/ersatztv.nix
+++ b/nixos/tests/ersatztv.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 
 {
   name = "ersatztv";
@@ -8,6 +8,7 @@
     { ... }:
     {
       services.ersatztv.enable = true;
+      environment.systemPackages = [ pkgs.jq ];
     };
   nodes.reconfigured =
     { ... }:
@@ -15,6 +16,7 @@
       services.ersatztv.enable = true;
       services.ersatztv.environment.ETV_UI_PORT = 8123;
       services.ersatztv.openFirewall = true;
+      environment.systemPackages = [ pkgs.jq ];
     };
 
   # ErsatzTV doesn't really have an API to speak of currently, so just check if it responds at all
@@ -25,17 +27,29 @@
       reconfiguredIp = (lib.head nodes.reconfigured.networking.interfaces.eth1.ipv4.addresses).address;
     in
     ''
+      def api_key(machine):
+          return machine.wait_until_succeeds(
+              "jq -er .ApiKey /var/lib/ersatztv/config/api-secrets.json"
+          ).strip()
+
+      def api_get(url, key):
+          return f"curl --fail -H 'X-Etv-Api-Key: {key}' {url}"
+
       start_all()
       basic.wait_for_unit("ersatztv.service")
       basic.wait_for_open_port(8409)
-      basic.succeed("curl --fail http://localhost:8409/api/sessions")
+      basic_key = api_key(basic)
+      basic.succeed(api_get("http://localhost:8409/api/sessions", basic_key))
 
       reconfigured.wait_for_unit("ersatztv.service")
       reconfigured.wait_for_open_port(8123)
-      reconfigured.succeed("curl --fail http://localhost:8123/api/sessions")
+      reconfigured_key = api_key(reconfigured)
+      reconfigured.succeed(api_get("http://localhost:8123/api/sessions", reconfigured_key))
 
       # Test that the firewall is open
-      reconfigured.fail("curl --fail --connect-timeout 5 http://${basicIp}:8409/api/sessions")
-      basic.succeed("curl --fail http://${reconfiguredIp}:8123/api/sessions")
+      reconfigured.fail(
+          api_get("--connect-timeout 5 http://${basicIp}:8409/api/sessions", basic_key)
+      )
+      basic.succeed(api_get("http://${reconfiguredIp}:8123/api/sessions", reconfigured_key))
     '';
 }
diff --git a/pkgs/by-name/er/ersatztv/nuget-deps.json b/pkgs/by-name/er/ersatztv/nuget-deps.json
index 96bbdc05f6e8..240de0f2e3d9 100644
--- a/pkgs/by-name/er/ersatztv/nuget-deps.json
+++ b/pkgs/by-name/er/ersatztv/nuget-deps.json
@@ -44,6 +44,11 @@
     "version": "2.0.0",
     "hash": "sha256-I22mdiA6Ltr0D2pyryUyS0z5YboBr5UY9LZFcer3FPs="
   },
+  {
+    "pname": "BouncyCastle.Cryptography",
+    "version": "2.7.0",
+    "hash": "sha256-8JH/zKtNA5k+Zgus4ndlmnne4JcvVNfx9L1G1oCWYkE="
+  },
   {
     "pname": "Chronic.Core",
     "version": "0.4.0",
@@ -101,8 +106,8 @@
   },
   {
     "pname": "FluentValidation",
-    "version": "12.1.1",
-    "hash": "sha256-lyAUmtH266O3GsYQUwNKjeDM2Fq3vs8EsQRxT5AxVRs="
+    "version": "12.2.0",
+    "hash": "sha256-hytCohgfVl4tG+rf3yC2zLBrW0c5gK0SAPROTb7uxqU="
   },
   {
     "pname": "FluentValidation.AspNetCore",
@@ -186,13 +191,13 @@
   },
   {
     "pname": "JsonPointer.Net",
-    "version": "7.0.2",
-    "hash": "sha256-DKB5bVBDFH5VaAFgc7UjblD/HIeqZSCHoEpTnLd9RR4="
+    "version": "7.0.3",
+    "hash": "sha256-K/R8lruhgsehLcxNQhRkoAOMY4Xr5XIb4q41O8hlhIg="
   },
   {
     "pname": "JsonSchema.Net",
-    "version": "9.4.0",
-    "hash": "sha256-9+F+pojifQHF5YJrD2CR89JNKy0e+7nXKVTuf/IYljo="
+    "version": "9.5.0",
+    "hash": "sha256-gtK6WXnyoFYCkhHZwuOLw0/GP2uWh3gUErBQRUQ9t2I="
   },
   {
     "pname": "LanguageExt.Core",
@@ -241,8 +246,8 @@
   },
   {
     "pname": "Markdig",
-    "version": "1.4.0",
-    "hash": "sha256-vdhDU6P0mfmJ8xEbM6zuvZQ0+KBpyos9oqBl8iMOe68="
+    "version": "1.5.1",
+    "hash": "sha256-9okSOVsDrku03tr8xwaX4eXKZshIC27gjIFX818h/sQ="
   },
   {
     "pname": "MedallionTopologicalSort",
@@ -276,33 +281,33 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Authentication.JwtBearer",
-    "version": "10.0.12",
-    "hash": "sha256-IU/+veKQnThKpmOxuZLV9dCcnDL3ENlVMFb66EzNdfs="
+    "version": "10.0.14",
+    "hash": "sha256-IHNVWOWe+8EBvSMJ577+mGr6CIylfKyy/6h4X04dbpQ="
   },
   {
     "pname": "Microsoft.AspNetCore.Authentication.OpenIdConnect",
-    "version": "10.0.12",
-    "hash": "sha256-W3pYq6kIZR6brxV8cWBsgD+lyzVstN0vQ1579WC6Xd4="
+    "version": "10.0.14",
+    "hash": "sha256-u0YqYdJvA8DhfBsUKYFaeuqWcw9neG+8LCebQ8UEK/Y="
   },
   {
     "pname": "Microsoft.AspNetCore.JsonPatch",
-    "version": "10.0.12",
-    "hash": "sha256-gt6McrmzZRLoBv8dbi+aLPDp7n2c9q9GCbj+xTOJ+WI="
+    "version": "10.0.14",
+    "hash": "sha256-zLk3g2vrYm9xgbV7R0uUOJsnZJ5Y9EMtlOOWek0rPLM="
   },
   {
     "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
-    "version": "10.0.12",
-    "hash": "sha256-NO2A2Lk7bB3LTum3kDT1rHdjwc2nYhLRjNm0fShE0II="
+    "version": "10.0.14",
+    "hash": "sha256-9hnstCqkUQiUnbxPlPfZoZ8Re4bOtvfVYDPkbnJnYZ4="
   },
   {
     "pname": "Microsoft.AspNetCore.OpenApi",
-    "version": "10.0.12",
-    "hash": "sha256-wgFQ5FKNBHSL2RH/mXaOLbLMdL2IryDyC9bKDXL3w+U="
+    "version": "10.0.14",
+    "hash": "sha256-apfyJFWq5DvIZkcs8dTP3LxNZSCRwYfwKgIpbeM69g8="
   },
   {
     "pname": "Microsoft.AspNetCore.SpaServices.Extensions",
-    "version": "10.0.12",
-    "hash": "sha256-WVfRch4BCeW5Q7n/EKQIiZNDu8J7evrgytEM7FI6gls="
+    "version": "10.0.14",
+    "hash": "sha256-c5kWXHsh9tCE3kaBSbm3q7S+NfV/OLCMBkloL2eyFbY="
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
@@ -421,13 +426,13 @@
   },
   {
     "pname": "Microsoft.Extensions.ApiDescription.Server",
-    "version": "10.0.12",
-    "hash": "sha256-bt1cj8Q1/UbdVSACqaHOzGSACGBksqBgdDN+533rjkY="
+    "version": "10.0.14",
+    "hash": "sha256-sRRF03887lSMO7RZ9W3lB9ZIY6PEWoLwgfxutcfoJE8="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Abstractions",
-    "version": "10.0.12",
-    "hash": "sha256-7pROPFkS/8YZNiSqtuddKKRJ8dRhfLyShg2ywFjGFrw="
+    "version": "10.0.14",
+    "hash": "sha256-K+XFw6cOVFHCsHc4r9/c6gKWgu90Zq+EHeZkFVOABEs="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Abstractions",
@@ -436,8 +441,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
-    "version": "10.0.12",
-    "hash": "sha256-eesVE88IPtS/p3NiHFkgOoIlx1A3gJXXEWXWgjAS2Mo="
+    "version": "10.0.14",
+    "hash": "sha256-MWPEjHpOVA+P4EiLnOBKaflAx9UY90XGVTMQozlO3m8="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
@@ -451,8 +456,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
-    "version": "10.0.12",
-    "hash": "sha256-0G3p03buPSiw/sZFs5aZOj63sE+8HvcJFlSgjZ4ecss="
+    "version": "10.0.14",
+    "hash": "sha256-sMoVuQeKRc/12LSIz9HHVzXMQCDRPDDbeXM+QkJu9a0="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -461,8 +466,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.12",
-    "hash": "sha256-9zl98oXLKjTIimkpcQwLjthJEzguKucI9zQGC8CRzlE="
+    "version": "10.0.14",
+    "hash": "sha256-lsCkICXAFxXnAqGv4i0L0UMEqO8vjmXIy6ZuhellwO0="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -486,8 +491,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
-    "version": "10.0.12",
-    "hash": "sha256-/iZ7EyG34YMYPtMEIHG8r1460kSoPh0n+wVQcTZ+ukg="
+    "version": "10.0.14",
+    "hash": "sha256-1uCl0r+ku7c/ZPcx7sl44kP4CSc6D9TxUNzu07e0Ma8="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
@@ -496,8 +501,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.12",
-    "hash": "sha256-uXnGMBkfbEi1SMrYZtgiSg7Q5ue+CrqH9FS1dZe2N3k="
+    "version": "10.0.14",
+    "hash": "sha256-EU4Bk0tjcAnVW009aOsGoi6xtv/75w2wlEJ2OP53LUk="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
@@ -506,8 +511,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.12",
-    "hash": "sha256-RmT6sKxLVriTUzP1nunngByKuW3nxXyztuuBkqWmHFU="
+    "version": "10.0.14",
+    "hash": "sha256-eaweSAmGYrBSKR5eCCnTf476Zae1RCfsEFQWmVlcrd8="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
@@ -541,8 +546,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics",
-    "version": "10.0.12",
-    "hash": "sha256-btuSRqd5BqC7kbtjF1xPcM33tJMo086q5ubEx7rPieo="
+    "version": "10.0.14",
+    "hash": "sha256-t115clhvOtgKyGVZANfdCMA9zjSIPd4nPi6fVyMzLWk="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
@@ -551,8 +556,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "10.0.12",
-    "hash": "sha256-Xs4eZg4/cHyy2L2hkDKUBkNLX6q0XV7m6o5RyTx0TsA="
+    "version": "10.0.14",
+    "hash": "sha256-80XD5+WLXDLP52OHyB/avAdKJDjQdo0rdh0+IgNsntk="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
@@ -561,8 +566,8 @@
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
-    "version": "10.0.12",
-    "hash": "sha256-SdrSOBqY5kT2i3ERBvBsAdtix/w7Sx55eZuncNDU2ec="
+    "version": "10.0.14",
+    "hash": "sha256-w8oXMVNZjf6c5z7emAR5GNXtmhGK9Wrr/xjuxSpgbVs="
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
@@ -571,13 +576,13 @@
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
-    "version": "10.0.12",
-    "hash": "sha256-U1NU8kwyMSLtu8OgkPfADiAe/7iKsQ2wQ+U3ogI9pw8="
+    "version": "10.0.14",
+    "hash": "sha256-tm5E2Ts5DkAgPwtVYJsuNNGCR8a36bIEL9rmoDLmxZg="
   },
   {
     "pname": "Microsoft.Extensions.Http",
-    "version": "10.0.12",
-    "hash": "sha256-eriSK4yWlA8HC0V4J4+qQGwqceeDDR//aaXSt8VtCek="
+    "version": "10.0.14",
+    "hash": "sha256-WvZVV0xn/8TwfqlFO2NfxdOWyJEyCoUZOKwiKLWpAt0="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -586,8 +591,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.12",
-    "hash": "sha256-U5kZ3JCVbSc6xn0k6Zrn2SqJOEi279NowdDmHlvJVak="
+    "version": "10.0.14",
+    "hash": "sha256-/cSTTzhXSCwqHP/UnB0L9ALxCxGwCTOm/GIugbUlJHQ="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -609,6 +614,11 @@
     "version": "10.0.12",
     "hash": "sha256-NOqqYK+2HtPYbi4maergxpDQ4jfopwZrpb20WjhnCec="
   },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "10.0.14",
+    "hash": "sha256-pKLCc8ewhBGk6tCwvMXhrDwDEsobttL41pxWSNALF+A="
+  },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
     "version": "8.0.0",
@@ -631,8 +641,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.12",
-    "hash": "sha256-7skJFvEdhOpB6UK1nL+C8eMnJth+mb5+4rJCTjFXD/c="
+    "version": "10.0.14",
+    "hash": "sha256-KpSvWLe9KPlz2mOI4KQoHWjUbvwZLy7ptm4pV2GY6Cs="
   },
   {
     "pname": "Microsoft.Extensions.Options",
@@ -641,8 +651,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
-    "version": "10.0.12",
-    "hash": "sha256-ccu5s7F57lHVQWs7hgLXEJvfxhrnQcDDkD/klZ4u1+E="
+    "version": "10.0.14",
+    "hash": "sha256-M1hJpHmjvFYvxl2PgdsS411Cpvk7+XILO87k0nY6+uc="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -651,8 +661,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.12",
-    "hash": "sha256-l+50Kv4MsGNFWCYvklzBErWILQnbjRaVdeVZAx2mOSI="
+    "version": "10.0.14",
+    "hash": "sha256-8u1dXFbG/Uzw5CN9oSHnbz0Ukulj83eW1cXi3Gh+7iw="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -696,8 +706,8 @@
   },
   {
     "pname": "Microsoft.IO.RecyclableMemoryStream",
-    "version": "3.0.1",
-    "hash": "sha256-unFg/5EcU/XKJbob4GtQC43Ydgi5VjeBGs7hfhj4EYo="
+    "version": "4.0.1",
+    "hash": "sha256-WKEsA5iw/rC5HVhykv/LIWbCQOPNiIjA3UO1BFGdJUA="
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
@@ -706,8 +716,8 @@
   },
   {
     "pname": "Microsoft.OpenApi",
-    "version": "2.12.0",
-    "hash": "sha256-B42H4dhWZye4EID+Xr6X8jh5n0XcNwncX6iShkyiKic="
+    "version": "2.12.2",
+    "hash": "sha256-OjW4VjHhx7h3thJEypPgQvaiScouBV/Vw9krVPGyR6k="
   },
   {
     "pname": "Mono.TextTemplating",
@@ -716,14 +726,19 @@
   },
   {
     "pname": "MudBlazor",
-    "version": "9.11.0",
-    "hash": "sha256-5HKsnwwFrdN5awcSfUh0ktADAXxXoIz/70sGTP8875E="
+    "version": "9.12.0",
+    "hash": "sha256-mc6j6iM1yMmOr3nPxCDfMS91/imtjU3tHHQXJbnBz9Y="
   },
   {
     "pname": "MySqlConnector",
     "version": "2.4.0",
     "hash": "sha256-vymVoL1G3Ia+mR7L3wcHwvvqL+2Xd9qJxsWBuJ7xiVs="
   },
+  {
+    "pname": "MySqlConnector",
+    "version": "2.6.2",
+    "hash": "sha256-PYdY0p0rGaXvqfeM+snK6CSocKr4ji463EC8483ax0g="
+  },
   {
     "pname": "NaturalSort.Extension",
     "version": "4.4.1",
@@ -806,38 +821,38 @@
   },
   {
     "pname": "ReactiveUI.Disposables",
-    "version": "8.2.0",
-    "hash": "sha256-olmyT323D8ofetv+hEQsbWpZFR9cyYxD4QsCnqNmtmI="
+    "version": "9.0.0",
+    "hash": "sha256-SliRkKtSAj6cn9uxuMEj3f+ZMBPiZgHnQUF37OHXHl8="
   },
   {
     "pname": "ReactiveUI.Primitives",
-    "version": "8.2.0",
-    "hash": "sha256-pUsxPdceRbO6kme3SUQ+uyIsEsDg+QPFhtJQcU67U+s="
+    "version": "9.0.0",
+    "hash": "sha256-9GoFS32WeS3xWJAUKPvJMPELzlIUce9aoUzBf6RPU1o="
   },
   {
     "pname": "ReactiveUI.Primitives.Core",
-    "version": "8.2.0",
-    "hash": "sha256-rT0VOhio4/as2z0hmbnbdno/oTrPLsyAOaOWxI90eQ0="
+    "version": "9.0.0",
+    "hash": "sha256-gMne0jrJ2rvdSde3PUAJBvouN1Fxf4625wAmmI5nKX0="
   },
   {
     "pname": "Refit",
-    "version": "16.3.0",
-    "hash": "sha256-uCSkU7K38PQQxTOEnK6kDj7b8MtC37NKpK2WrNN4zb8="
+    "version": "16.4.0",
+    "hash": "sha256-v1XIvaWZn6bYVZ0rOjdOWygvVOzJ4ZhmnDpA6yEcy3w="
   },
   {
     "pname": "Refit.HttpClientFactory",
-    "version": "16.3.0",
-    "hash": "sha256-2iXEElQsYwTu92dRXUhzYBGbhMg09x/9TC2cuhmHwZ8="
+    "version": "16.4.0",
+    "hash": "sha256-1dFRTjbcpMou6idWpINjcQZhMHu8JE1Vxaj6DwsiLNA="
   },
   {
     "pname": "Refit.Newtonsoft.Json",
-    "version": "16.3.0",
-    "hash": "sha256-goa8q0iUfjBuZbvbtAtMYzx7dB8SK7XQskYPzdFsSOo="
+    "version": "16.4.0",
+    "hash": "sha256-NspdUI1G/O7OjCLHeLtMFvHdmz7g7ux4Il0es5DBS/k="
   },
   {
     "pname": "Refit.Xml",
-    "version": "16.3.0",
-    "hash": "sha256-TtskpG8J/a+mwxn+WNrNVXCe/brcC4r6lj2076Nc/Q8="
+    "version": "16.4.0",
+    "hash": "sha256-ENyZgWtNOlLUzMytnRc2vvsSm4inqAe5yk6lj34PTto="
   },
   {
     "pname": "RichTextKit.Stbear",
@@ -846,13 +861,13 @@
   },
   {
     "pname": "Scalar.AspNetCore",
-    "version": "2.17.14",
-    "hash": "sha256-AOtKz3UOvg9yVVLOZoZmU/zWm19Eu7DExPvuoCN5aSI="
+    "version": "2.18.5",
+    "hash": "sha256-qQRD8vf1qu/7iqkssnFqn8gzbxWJl0v6CBNCXxbjsIk="
   },
   {
     "pname": "Scriban.Signed",
-    "version": "7.5.0",
-    "hash": "sha256-nIukBHRZhlV4JylamnQMoXZu6Pl8z2PIakb9SFMGjVw="
+    "version": "7.5.3",
+    "hash": "sha256-GvEer5RCRevBZ9AJGzfE4dUrznobUPHQDzjWt6nTOmI="
   },
   {
     "pname": "Serilog",
@@ -931,8 +946,8 @@
   },
   {
     "pname": "SkiaSharp",
-    "version": "4.153.1",
-    "hash": "sha256-nPD6aBIj1JVr+9N5lcnqqNJZk1rj0ZX6xoH/mk6cSBY="
+    "version": "4.154.0",
+    "hash": "sha256-Wld8lL7KdxdcR5UDr+e8jYtLnngUdot9cz7mqMaWqzo="
   },
   {
     "pname": "SkiaSharp.HarfBuzz",
@@ -946,18 +961,18 @@
   },
   {
     "pname": "SkiaSharp.NativeAssets.Linux.NoDependencies",
-    "version": "4.153.1",
-    "hash": "sha256-FnhXLdXRSIw/OYkkYL7BbCsJQkifOlFJq/vLrj2lNDE="
+    "version": "4.154.0",
+    "hash": "sha256-ZixzUQd8TscVk8T22564n2edJPdR2yD19GFeirL2UO4="
   },
   {
     "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "4.153.1",
-    "hash": "sha256-2olnSU6xHYgUlND9JWKJMXTpIFbUHCLJB7KjbK8QMsk="
+    "version": "4.154.0",
+    "hash": "sha256-3GSWrYQ6H7wZxfHdocQRTXLHFL6tvYwHY8+efqw+FgA="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "4.153.1",
-    "hash": "sha256-wnsEM40eTUAMIN5TQ1YxC5lx4SPggccyr5flb1Vy4a4="
+    "version": "4.154.0",
+    "hash": "sha256-7HFSLXY3E/k/f+fbqQE3wuQz+K9xZQvPJluTvAp+Hpc="
   },
   {
     "pname": "SQLite",
@@ -1006,8 +1021,8 @@
   },
   {
     "pname": "System.CommandLine",
-    "version": "2.0.12",
-    "hash": "sha256-SUCaKOYrCvfw3JjQcJhyXryXaa8ao7BmctGfYoR7zuk="
+    "version": "2.0.14",
+    "hash": "sha256-JtMJJZrE/8x2CS8PVklFnnfzIUM5D5gBmuI7bSxZJmc="
   },
   {
     "pname": "System.Composition",
@@ -1096,8 +1111,8 @@
   },
   {
     "pname": "TimeZoneConverter",
-    "version": "7.2.0",
-    "hash": "sha256-M2ETmUMPB6VWFxYrmRPV506Kl4SeXHYRgiTqaqnNBDQ="
+    "version": "8.0.0",
+    "hash": "sha256-FkhhXx0JNFqRTs1oDeef57wAXqBheZpJhbM60S0AyfI="
   },
   {
     "pname": "VueCliMiddleware",
@@ -1106,8 +1121,8 @@
   },
   {
     "pname": "WebMarkupMin.Core",
-    "version": "2.22.5",
-    "hash": "sha256-q77hyQkcY8r9eefX0sJfk80BaFCd7c+wf4xaKBvZd8k="
+    "version": "2.23.0",
+    "hash": "sha256-n4ScqaGP7fJRxUdUm3O6i2ype5VdD2n79Ys6UDyTn7A="
   },
   {
     "pname": "Winista.MimeDetect",
diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
index 19f460e59fd2..14b4fa898ec3 100644
--- a/pkgs/by-name/er/ersatztv/package.nix
+++ b/pkgs/by-name/er/ersatztv/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "ersatztv";
-  version = "26.11.3";
+  version = "26.11.6";
 
   src = fetchFromGitHub {
     owner = "ErsatzTV";
     repo = "legacy";
     rev = "v${version}";
-    sha256 = "sha256-q2eZn6TPCt/F4QV3Yde7Fy4J62CQjJam1LaEZvIrNtc=";
+    sha256 = "sha256-Z6kvKPiEc3YQPexZ0U30crgSt2HC3nDhlFpw/6KosQU=";
   };
   postPatch = ''
     # Remove config of development tools that don't end up in
