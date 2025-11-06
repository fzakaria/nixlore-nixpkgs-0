From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json-server: migrate from nodePackages
Date: Thu, 06 Nov 2025 20:27:32 +0000
Message-ID: <459252.patch.86cfef9c19df@nixpkgs.nixlore.dev>
In-Reply-To: <459252@nixpkgs.nixlore.dev>
References: <459252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459252/commits/86cfef9c19dfec0bd096b4ecdc82f2539bd81f5a
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-server/package.nix       |  29 ++
 pkgs/development/node-packages/aliases.nix    |   1 +
 .../node-packages/node-packages.json          |   1 -
 .../node-packages/node-packages.nix           | 379 ------------------
 4 files changed, 30 insertions(+), 380 deletions(-)
 create mode 100644 pkgs/by-name/js/json-server/package.nix

diff --git a/pkgs/by-name/js/json-server/package.nix b/pkgs/by-name/js/json-server/package.nix
new file mode 100644
index 000000000000..1ae45a94041b
--- /dev/null
+++ b/pkgs/by-name/js/json-server/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "json-server";
+  version = "1.0.0-beta.3";
+
+  src = fetchFromGitHub {
+    owner = "typicode";
+    repo = "json-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NDSmlW5SiA81Tf6kfkaaKUh05aGZEBajqkLZoxBv0Wc=";
+  };
+
+  npmDepsHash = "sha256-HZmCxMKgxJ+ZiRDXh/iVmytNMbPoYzSuI0F8YmkcfZI=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Get a full fake REST API with zero coding in less than 30 seconds";
+    homepage = "https://github.com/typicode/json-server";
+    license = lib.licenses.fairsource09;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+})
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 5825fe0b683d..b7953150a3ab 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -148,6 +148,7 @@ mapAliases {
   inherit (pkgs) jake; # added 2023-08-19
   inherit (pkgs) javascript-typescript-langserver; # added 2023-08-19
   inherit (pkgs) jsonplaceholder; # Added 2025-11-04
+  inherit (pkgs) json-server; # Added 2025-11-06
   joplin = pkgs.joplin-cli; # Added 2025-11-02
   inherit (pkgs) kaput-cli; # added 2024-12-03
   karma = pkgs.karma-runner; # added 2023-07-29
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index ccdb654c4503..2396c250711b 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -85,7 +85,6 @@
 , "json"
 , "json-diff"
 , "json-refs"
-, "json-server"
 , "jsonlint"
 , "katex"
 , "lcov-result-merger"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index a5953db51ca9..f57fbd568fde 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -2462,15 +2462,6 @@ let
         sha512 = "OLkDZSqkA1mkoPNPvLFXyI6fb0enCuFji6Zfditi/CLAo9kmIhQFmEUDu4krSB8i908EljG8YwL5Xjxzm5wsWA==";
       };
     };
-    "@polka/url-1.0.0-next.28" = {
-      name = "_at_polka_slash_url";
-      packageName = "@polka/url";
-      version = "1.0.0-next.28";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@polka/url/-/url-1.0.0-next.28.tgz";
-        sha512 = "8LduaNlMZGwdZ6qWrKlfa+2M4gahzFkprZiAt2TF8uS0qQgBizKXpXURqvTJ4WtmupWxaLqjRb2UCTe72mu+Aw==";
-      };
-    };
     "@prisma/config-6.5.0" = {
       name = "_at_prisma_slash_config";
       packageName = "@prisma/config";
@@ -3317,177 +3308,6 @@ let
         sha512 = "DV/Re3DPVY+BhBtLZ3dmP4mP6YMLSsgq9qGLXwOV38lvNF/fBlgvQswzlXmzCEefL/3q2eMoefZpOI/+GLuCNA==";
       };
     };
-    "@tinyhttp/accepts-2.2.3" = {
-      name = "_at_tinyhttp_slash_accepts";
-      packageName = "@tinyhttp/accepts";
-      version = "2.2.3";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/accepts/-/accepts-2.2.3.tgz";
-        sha512 = "9pQN6pJAJOU3McmdJWTcyq7LLFW8Lj5q+DadyKcvp+sxMkEpktKX5sbfJgJuOvjk6+1xWl7pe0YL1US1vaO/1w==";
-      };
-    };
-    "@tinyhttp/app-2.5.2" = {
-      name = "_at_tinyhttp_slash_app";
-      packageName = "@tinyhttp/app";
-      version = "2.5.2";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/app/-/app-2.5.2.tgz";
-        sha512 = "DcB3Y8GQppLQlO2VxRYF7LzTEAoZb+VRQXuIsErcu2fNaM1xdx6NQZDso5rlZUiaeg6KYYRfU34N4XkZbv6jSA==";
-      };
-    };
-    "@tinyhttp/content-disposition-2.2.2" = {
-      name = "_at_tinyhttp_slash_content-disposition";
-      packageName = "@tinyhttp/content-disposition";
-      version = "2.2.2";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/content-disposition/-/content-disposition-2.2.2.tgz";
-        sha512 = "crXw1txzrS36huQOyQGYFvhTeLeG0Si1xu+/l6kXUVYpE0TjFjEZRqTbuadQLfKGZ0jaI+jJoRyqaWwxOSHW2g==";
-      };
-    };
-    "@tinyhttp/content-type-0.1.4" = {
-      name = "_at_tinyhttp_slash_content-type";
-      packageName = "@tinyhttp/content-type";
-      version = "0.1.4";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/content-type/-/content-type-0.1.4.tgz";
-        sha512 = "dl6f3SHIJPYbhsW1oXdrqOmLSQF/Ctlv3JnNfXAE22kIP7FosqJHxkz/qj2gv465prG8ODKH5KEyhBkvwrueKQ==";
-      };
-    };
-    "@tinyhttp/cookie-2.1.1" = {
-      name = "_at_tinyhttp_slash_cookie";
-      packageName = "@tinyhttp/cookie";
-      version = "2.1.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/cookie/-/cookie-2.1.1.tgz";
-        sha512 = "h/kL9jY0e0Dvad+/QU3efKZww0aTvZJslaHj3JTPmIPC9Oan9+kYqmh3M6L5JUQRuTJYFK2nzgL2iJtH2S+6dA==";
-      };
-    };
-    "@tinyhttp/cookie-signature-2.1.1" = {
-      name = "_at_tinyhttp_slash_cookie-signature";
-      packageName = "@tinyhttp/cookie-signature";
-      version = "2.1.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/cookie-signature/-/cookie-signature-2.1.1.tgz";
-        sha512 = "VDsSMY5OJfQJIAtUgeQYhqMPSZptehFSfvEEtxr+4nldPA8IImlp3QVcOVuK985g4AFR4Hl1sCbWCXoqBnVWnw==";
-      };
-    };
-    "@tinyhttp/cors-2.0.1" = {
-      name = "_at_tinyhttp_slash_cors";
-      packageName = "@tinyhttp/cors";
-      version = "2.0.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/cors/-/cors-2.0.1.tgz";
-        sha512 = "qrmo6WJuaiCzKWagv2yA/kw6hIISfF/hOqPWwmI6w0o8apeTMmRN3DoCFvQ/wNVuWVdU5J4KU7OX8aaSOEq51A==";
-      };
-    };
-    "@tinyhttp/encode-url-2.1.1" = {
-      name = "_at_tinyhttp_slash_encode-url";
-      packageName = "@tinyhttp/encode-url";
-      version = "2.1.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/encode-url/-/encode-url-2.1.1.tgz";
-        sha512 = "AhY+JqdZ56qV77tzrBm0qThXORbsVjs/IOPgGCS7x/wWnsa/Bx30zDUU/jPAUcSzNOzt860x9fhdGpzdqbUeUw==";
-      };
-    };
-    "@tinyhttp/etag-2.1.2" = {
-      name = "_at_tinyhttp_slash_etag";
-      packageName = "@tinyhttp/etag";
-      version = "2.1.2";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/etag/-/etag-2.1.2.tgz";
-        sha512 = "j80fPKimGqdmMh6962y+BtQsnYPVCzZfJw0HXjyH70VaJBHLKGF+iYhcKqzI3yef6QBNa8DKIPsbEYpuwApXTw==";
-      };
-    };
-    "@tinyhttp/forwarded-2.1.2" = {
-      name = "_at_tinyhttp_slash_forwarded";
-      packageName = "@tinyhttp/forwarded";
-      version = "2.1.2";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/forwarded/-/forwarded-2.1.2.tgz";
-        sha512 = "9H/eulJ68ElY/+zYpTpNhZ7vxGV+cnwaR6+oQSm7bVgZMyuQfgROW/qvZuhmgDTIxnGMXst+Ba4ij6w6Krcs3w==";
-      };
-    };
-    "@tinyhttp/logger-2.1.0" = {
-      name = "_at_tinyhttp_slash_logger";
-      packageName = "@tinyhttp/logger";
-      version = "2.1.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/logger/-/logger-2.1.0.tgz";
-        sha512 = "Ma1fJ9CwUbn9r61/4HW6+nflsVoslpOnCrfQ6UeZq7GGIgwLzofms3HoSVG7M+AyRMJpxlfcDdbH5oFVroDMKA==";
-      };
-    };
-    "@tinyhttp/proxy-addr-2.2.1" = {
-      name = "_at_tinyhttp_slash_proxy-addr";
-      packageName = "@tinyhttp/proxy-addr";
-      version = "2.2.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/proxy-addr/-/proxy-addr-2.2.1.tgz";
-        sha512 = "BicqMqVI91hHq2BQmnqJUh0FQUnx7DncwSGgu2ghlh+JZG2rHK2ZN/rXkfhrx1rrUw6hnd0L36O8GPMh01+dDQ==";
-      };
-    };
-    "@tinyhttp/req-2.2.5" = {
-      name = "_at_tinyhttp_slash_req";
-      packageName = "@tinyhttp/req";
-      version = "2.2.5";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/req/-/req-2.2.5.tgz";
-        sha512 = "trfsXwtmsNjMcGKcLJ+45h912kLRqBQCQD06ams3Tq0kf4gHLxjHjoYOC1Z9yGjOn81XllRx8wqvnvr+Kbe3gw==";
-      };
-    };
-    "@tinyhttp/res-2.2.5" = {
-      name = "_at_tinyhttp_slash_res";
-      packageName = "@tinyhttp/res";
-      version = "2.2.5";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/res/-/res-2.2.5.tgz";
-        sha512 = "yBsqjWygpuKAVz4moWlP4hqzwiDDqfrn2mA0wviJAcgvGiyOErtlQwXY7aj3aPiCpURvxvEFO//Gdy6yV+xEpA==";
-      };
-    };
-    "@tinyhttp/router-2.2.3" = {
-      name = "_at_tinyhttp_slash_router";
-      packageName = "@tinyhttp/router";
-      version = "2.2.3";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/router/-/router-2.2.3.tgz";
-        sha512 = "O0MQqWV3Vpg/uXsMYg19XsIgOhwjyhTYWh51Qng7bxqXixxx2PEvZWnFjP7c84K7kU/nUX41KpkEBTLnznk9/Q==";
-      };
-    };
-    "@tinyhttp/send-2.2.3" = {
-      name = "_at_tinyhttp_slash_send";
-      packageName = "@tinyhttp/send";
-      version = "2.2.3";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/send/-/send-2.2.3.tgz";
-        sha512 = "o4cVHHGQ8WjVBS8UT0EE/2WnjoybrfXikHwsRoNlG1pfrC/Sd01u1N4Te8cOd/9aNGLr4mGxWb5qTm2RRtEi7g==";
-      };
-    };
-    "@tinyhttp/type-is-2.2.4" = {
-      name = "_at_tinyhttp_slash_type-is";
-      packageName = "@tinyhttp/type-is";
-      version = "2.2.4";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/type-is/-/type-is-2.2.4.tgz";
-        sha512 = "7F328NheridwjIfefBB2j1PEcKKABpADgv7aCJaE8x8EON77ZFrAkI3Rir7pGjopV7V9MBmW88xUQigBEX2rmQ==";
-      };
-    };
-    "@tinyhttp/url-2.1.1" = {
-      name = "_at_tinyhttp_slash_url";
-      packageName = "@tinyhttp/url";
-      version = "2.1.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/url/-/url-2.1.1.tgz";
-        sha512 = "POJeq2GQ5jI7Zrdmj22JqOijB5/GeX+LEX7DUdml1hUnGbJOTWDx7zf2b5cCERj7RoXL67zTgyzVblBJC+NJWg==";
-      };
-    };
-    "@tinyhttp/vary-0.1.3" = {
-      name = "_at_tinyhttp_slash_vary";
-      packageName = "@tinyhttp/vary";
-      version = "0.1.3";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@tinyhttp/vary/-/vary-0.1.3.tgz";
-        sha512 = "SoL83sQXAGiHN1jm2VwLUWQSQeDAAl1ywOm6T0b0Cg1CZhVsjoiZadmjhxF6FHCCY7OHHVaLnTgSMxTPIDLxMg==";
-      };
-    };
     "@tokenizer/token-0.3.0" = {
       name = "_at_tokenizer_slash_token";
       packageName = "@tokenizer/token";
@@ -10041,15 +9861,6 @@ let
         sha512 = "GODcnWq3YGoTnygPfi02ygEiRxqUxpJwuRHjdhJYuxpcZmDq4rjBiXYmbCCzStxo176ixfLT6i4NPwQooRySnw==";
       };
     };
-    "dayjs-1.11.13" = {
-      name = "dayjs";
-      packageName = "dayjs";
-      version = "1.11.13";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/dayjs/-/dayjs-1.11.13.tgz";
-        sha512 = "oaMBel6gjolK862uaPQOVTA7q3TZhuSvuMQAAglQDOWYO9A91IrAOUJEyKVlqJlHE0vq5p5UXxzdPfMH/x6xNg==";
-      };
-    };
     "deasync-0.1.20" = {
       name = "deasync";
       packageName = "deasync";
@@ -11589,15 +11400,6 @@ let
         sha512 = "Zf5H2Kxt2xjTvbJvP2ZWLEICxA6j+hAmMzIlypy4xcBg1vKVnx89Wy0GbS+kf5cwCVFFzdCFh2XSCFNULS6csw==";
       };
     };
-    "es-escape-html-0.1.1" = {
-      name = "es-escape-html";
-      packageName = "es-escape-html";
-      version = "0.1.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/es-escape-html/-/es-escape-html-0.1.1.tgz";
-        sha512 = "yUx1o+8RsG7UlszmYPtks+dm6Lho2m8lgHMOsLJQsFI0R8XwUJwiMhM1M4E/S8QLeGyf6MkDV/pWgjQ0tdTSyQ==";
-      };
-    };
     "es-get-iterator-1.1.3" = {
       name = "es-get-iterator";
       packageName = "es-get-iterator";
@@ -12228,15 +12030,6 @@ let
         sha512 = "kVscqXk4OCp68SZ0dkgEKVi6/8ij300KBWTJq32P/dYeWTSwK41WyTxalN1eRmA5Z9UU/LX9D7FWSmV9SAYx6g==";
       };
     };
-    "eta-3.5.0" = {
-      name = "eta";
-      packageName = "eta";
-      version = "3.5.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/eta/-/eta-3.5.0.tgz";
-        sha512 = "e3x3FBvGzeCIHhF+zhK8FZA2vC5uFn6b4HJjegUbIWrDb4mJ7JjTGMJY9VGIbRVpmSwHopNiaJibhjIr+HfLug==";
-      };
-    };
     "etag-1.8.1" = {
       name = "etag";
       packageName = "etag";
@@ -15045,15 +14838,6 @@ let
         sha512 = "F/1DnUGPopORZi0ni+CvrCgHQ5FyEAHRLSApuYWMmrbSwoN2Mn/7k+Gl38gJnR7yyDZk6WLXwiGod1JOWNDKGw==";
       };
     };
-    "header-range-parser-1.1.3" = {
-      name = "header-range-parser";
-      packageName = "header-range-parser";
-      version = "1.1.3";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/header-range-parser/-/header-range-parser-1.1.3.tgz";
-        sha512 = "B9zCFt3jH8g09LR1vHL4pcAn8yMEtlSlOUdQemzHMRKMImNIhhszdeosYFfNW0WXKQtXIlWB+O4owHJKvEJYaA==";
-      };
-    };
     "heap-0.2.7" = {
       name = "heap";
       packageName = "heap";
@@ -15396,15 +15180,6 @@ let
         sha512 = "YQF7j8Qf/Rlby0IbRPiWfNZt6aeUv3K0Pi0x3crbMZN+7F8dPn5k4b3n897vpM1Vk8Mg2fhOYc9fktKEQWMy/Q==";
       };
     };
-    "http-status-emojis-2.2.0" = {
-      name = "http-status-emojis";
-      packageName = "http-status-emojis";
-      version = "2.2.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/http-status-emojis/-/http-status-emojis-2.2.0.tgz";
-        sha512 = "ompKtgwpx8ff0hsbpIB7oE4ax1LXoHmftsHHStMELX56ivG3GhofTX8ZHWlUaFKfGjcGjw6G3rPk7dJRXMmbbg==";
-      };
-    };
     "http2-client-1.3.5" = {
       name = "http2-client";
       packageName = "http2-client";
@@ -15828,15 +15603,6 @@ let
         sha512 = "IClj+Xz94+d7irH5qRyfJonOdfTzuDaifE6ZPWfx0N0+/ATZCbuTPq2prFl526urkQd90WyUKIh1DfBQ2hMz9A==";
       };
     };
-    "inflection-3.0.2" = {
-      name = "inflection";
-      packageName = "inflection";
-      version = "3.0.2";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/inflection/-/inflection-3.0.2.tgz";
-        sha512 = "+Bg3+kg+J6JUWn8J6bzFmOWkTQ6L/NHfDRSYU+EVvuKHDxUDHAXgqixHfVlzuBQaPOTac8hn43aPhMNk6rMe3g==";
-      };
-    };
     "inflight-1.0.6" = {
       name = "inflight";
       packageName = "inflight";
@@ -19509,15 +19275,6 @@ let
         sha512 = "RPNliZOFkqFumDhvYqOaNY4Uz9oJM2K9tC6JWsJJsNdhuONW4LQHRBpb0qf4pJApVffI5N39SwzWZJuEhfd7eQ==";
       };
     };
-    "lowdb-7.0.1" = {
-      name = "lowdb";
-      packageName = "lowdb";
-      version = "7.0.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/lowdb/-/lowdb-7.0.1.tgz";
-        sha512 = "neJAj8GwF0e8EpycYIDFqEPcx9Qz4GUho20jWFR7YiFeXzF1YMLdxB36PypcTSPMA+4+LvgyMacYhlr18Zlymw==";
-      };
-    };
     "lower-case-2.0.2" = {
       name = "lower-case";
       packageName = "lower-case";
@@ -20995,15 +20752,6 @@ let
         sha512 = "115fLhvZVqWwHPbClyntxEVfVDfl9DLLTuJvq3g2O/Oxi8AiNouAHvDSzHS0viUJc+V5vm3eq91Xwqn9dp4jRA==";
       };
     };
-    "milliparsec-4.0.0" = {
-      name = "milliparsec";
-      packageName = "milliparsec";
-      version = "4.0.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/milliparsec/-/milliparsec-4.0.0.tgz";
-        sha512 = "/wk9d4Z6/9ZvoEH/6BI4TrTCgmkpZPuSRN/6fI9aUHOfXdNTuj/VhLS7d+NqG26bi6L9YmGXutVYvWC8zQ0qtA==";
-      };
-    };
     "mime-1.6.0" = {
       name = "mime";
       packageName = "mime";
@@ -21022,15 +20770,6 @@ let
         sha512 = "USPkMeET31rOMiarsBNIHZKLGgvKc/LrjofAnBlOttf5ajRvqiRA8QsenbcooctK6d6Ts6aqZXBA+XbkKthiQg==";
       };
     };
-    "mime-4.0.4" = {
-      name = "mime";
-      packageName = "mime";
-      version = "4.0.4";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/mime/-/mime-4.0.4.tgz";
-        sha512 = "v8yqInVjhXyqP6+Kw4fV3ZzeMRqEW6FotRsKXjRS5VMTNIuXsdRoAvklpoRgSqXm6o9VNH4/C0mgedko9DdLsQ==";
-      };
-    };
     "mime-db-1.33.0" = {
       name = "mime-db";
       packageName = "mime-db";
@@ -21544,15 +21283,6 @@ let
         sha512 = "tzzskb3bG8LvYGFF/mDTpq3jpI6Q9wc3LEmBaghu+DdCssd1FakN7Bc0hVNmEyGq1bq3RgfkCb3cmQLpNPOroA==";
       };
     };
-    "mrmime-2.0.1" = {
-      name = "mrmime";
-      packageName = "mrmime";
-      version = "2.0.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/mrmime/-/mrmime-2.0.1.tgz";
-        sha512 = "Y3wQdFg2Va6etvQ5I82yUhGdsKrcYox6p7FfL1LbK2J4V01F9TGlepTIhnK24t7koZibmg82KGglhA1XK5IsLQ==";
-      };
-    };
     "ms-0.7.3" = {
       name = "ms";
       packageName = "ms";
@@ -26018,15 +25748,6 @@ let
         sha512 = "dYqgNSZbDwkaJ2ceRd9ojCGjBq+mOm9LmtXnAnEGyHhN/5R7iDW2TRw3h+o/jCFxus3P2LfWIIiwowAjANm7IA==";
       };
     };
-    "regexparam-2.0.2" = {
-      name = "regexparam";
-      packageName = "regexparam";
-      version = "2.0.2";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/regexparam/-/regexparam-2.0.2.tgz";
-        sha512 = "A1PeDEYMrkLrfyOwv2jwihXbo9qxdGD3atBYQA9JJgreAx8/7rC6IUkWOw2NQlOxLp2wL0ifQbh1HuidDfYA6w==";
-      };
-    };
     "registry-auth-token-3.3.2" = {
       name = "registry-auth-token";
       packageName = "registry-auth-token";
@@ -28160,15 +27881,6 @@ let
         sha512 = "awzaaIPtYFdexLr6TBpcZSGPB6D1RInNO/qNetgaJloPDF/D0GkVtLvGEp8InfmLV7CyLyQ5fIRP+tVN/JmWQA==";
       };
     };
-    "sirv-2.0.4" = {
-      name = "sirv";
-      packageName = "sirv";
-      version = "2.0.4";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/sirv/-/sirv-2.0.4.tgz";
-        sha512 = "94Bdh3cC2PKrbgSOUqTiGPWVZeSiXfKOVZNJniWoqrWrRkB1CJzBU3NEbiTsPcYy1lDsANA/THzS+9WBiy5nfQ==";
-      };
-    };
     "skin-tone-4.0.0" = {
       name = "skin-tone";
       packageName = "skin-tone";
@@ -28502,15 +28214,6 @@ let
         sha512 = "aUYIEU/UviqPgc8mHR6IW1EGxkAXpeRETYcrzg8cLAvUPZcpAlleSXHV2mY7G12GphSH6Gzv+4MMVSSkbdteHg==";
       };
     };
-    "sort-on-6.1.0" = {
-      name = "sort-on";
-      packageName = "sort-on";
-      version = "6.1.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/sort-on/-/sort-on-6.1.0.tgz";
-        sha512 = "WTECP0nYNWO1n2g5bpsV0yZN9cBmZsF8ThHFbOqVN0HBFRoaQZLLEMvMmJlKHNPYQeVngeI5+jJzIfFqOIo1OA==";
-      };
-    };
     "source-map-0.5.7" = {
       name = "source-map";
       packageName = "source-map";
@@ -28970,15 +28673,6 @@ let
         sha512 = "ZnWpYnYugiOVEY5GkcuJK1io5V8QmNYChG62gSit9pQVGErXtrKuPC55ITaVSukmMta5qpMU7vqLt2Lnni4f/g==";
       };
     };
-    "steno-4.0.2" = {
-      name = "steno";
-      packageName = "steno";
-      version = "4.0.2";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/steno/-/steno-4.0.2.tgz";
-        sha512 = "yhPIQXjrlt1xv7dyPQg2P17URmXbuM5pdGkpiMB3RenprfiBlvK415Lctfe0eshk90oA7/tNq7WEiMK8RSP39A==";
-      };
-    };
     "stop-iteration-iterator-1.1.0" = {
       name = "stop-iteration-iterator";
       packageName = "stop-iteration-iterator";
@@ -30302,15 +29996,6 @@ let
         sha512 = "F+3tYmXnpO2gyhZQ7o8yakELJH3FtKISI/FU0iWvchOWFUXiFnjbEBoumSzfcK1P71Qxzx2az4lVK4Dkq4KSew==";
       };
     };
-    "totalist-3.0.1" = {
-      name = "totalist";
-      packageName = "totalist";
-      version = "3.0.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/totalist/-/totalist-3.0.1.tgz";
-        sha512 = "sf4i37nQ2LBx4m3wB74y+ubopq6W/dIzXg0FDGjsYnZHVa1Da8FH853wlL2gtUhg+xJXjfk3kUZS3BRoQeoQBQ==";
-      };
-    };
     "tough-cookie-2.4.3" = {
       name = "tough-cookie";
       packageName = "tough-cookie";
@@ -42515,70 +42200,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  json-server = nodeEnv.buildNodePackage {
-    name = "json-server";
-    packageName = "json-server";
-    version = "1.0.0-beta.3";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/json-server/-/json-server-1.0.0-beta.3.tgz";
-      sha512 = "DwE69Ep5ccwIJZBUIWEENC30Yj8bwr4Ax9W9VoIWAYnB8Sj4ReptscO8/DRHv/nXwVlmb3Bk73Ls86+VZdYkkA==";
-    };
-    dependencies = [
-      sources."@polka/url-1.0.0-next.28"
-      sources."@tinyhttp/accepts-2.2.3"
-      sources."@tinyhttp/app-2.5.2"
-      sources."@tinyhttp/content-disposition-2.2.2"
-      sources."@tinyhttp/content-type-0.1.4"
-      sources."@tinyhttp/cookie-2.1.1"
-      sources."@tinyhttp/cookie-signature-2.1.1"
-      sources."@tinyhttp/cors-2.0.1"
-      sources."@tinyhttp/encode-url-2.1.1"
-      sources."@tinyhttp/etag-2.1.2"
-      sources."@tinyhttp/forwarded-2.1.2"
-      sources."@tinyhttp/logger-2.1.0"
-      sources."@tinyhttp/proxy-addr-2.2.1"
-      sources."@tinyhttp/req-2.2.5"
-      sources."@tinyhttp/res-2.2.5"
-      sources."@tinyhttp/router-2.2.3"
-      sources."@tinyhttp/send-2.2.3"
-      sources."@tinyhttp/type-is-2.2.4"
-      sources."@tinyhttp/url-2.1.1"
-      sources."@tinyhttp/vary-0.1.3"
-      sources."chalk-5.4.1"
-      sources."chokidar-4.0.3"
-      sources."colorette-2.0.20"
-      sources."dayjs-1.11.13"
-      sources."dot-prop-9.0.0"
-      sources."es-escape-html-0.1.1"
-      sources."eta-3.5.0"
-      sources."header-range-parser-1.1.3"
-      sources."http-status-emojis-2.2.0"
-      sources."inflection-3.0.2"
-      sources."ipaddr.js-2.2.0"
-      sources."json5-2.2.3"
-      sources."lowdb-7.0.1"
-      sources."milliparsec-4.0.0"
-      sources."mime-4.0.4"
-      sources."mrmime-2.0.1"
-      sources."negotiator-0.6.4"
-      sources."readdirp-4.1.2"
-      sources."regexparam-2.0.2"
-      sources."sirv-2.0.4"
-      sources."sort-on-6.1.0"
-      sources."steno-4.0.2"
-      sources."totalist-3.0.1"
-      sources."type-fest-4.37.0"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "[![Node.js CI](https://github.com/typicode/json-server/actions/workflows/node.js.yml/badge.svg)](https://github.com/typicode/json-server/actions/workflows/node.js.yml)";
-      homepage = "https://github.com/typicode/json-server#readme";
-      license = "SEE LICENSE IN ./LICENSE";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   jsonlint = nodeEnv.buildNodePackage {
     name = "jsonlint";
     packageName = "jsonlint";
