From: "KFears" <kfearsoff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sockseek: 3.0.5 -> 3.0.6
Date: Tue, 13 Oct 2026 20:01:11 +0000
Message-ID: <573742.patch.2340a8ec3436@nixpkgs.nixlore.dev>
In-Reply-To: <573742@nixpkgs.nixlore.dev>
References: <573742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573742/commits/2340a8ec343662f2fa11cd16d37006e77879d135
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from the updated version, this also correctly sets the runtime
.NET to be ASP.NET Core runtime. In review, it was brought up that the
runtime comes from SDK by default, but seems that it is not the case for
ASP.NET Core, as before this commit, sockseek was crashing with "No
frameworks were found". This was overlooked during catfeeding because
removal of ASP.NET Core from the origional PR was done at the last
second. Oopsie!

Signed-off-by: KFears <kfearsoff@gmail.com>
---
 pkgs/by-name/so/sockseek/deps.json   | 114 +++++++++++++--------------
 pkgs/by-name/so/sockseek/package.nix |   6 +-
 2 files changed, 61 insertions(+), 59 deletions(-)

diff --git a/pkgs/by-name/so/sockseek/deps.json b/pkgs/by-name/so/sockseek/deps.json
index 88f999e06ba3..036e8dddb752 100644
--- a/pkgs/by-name/so/sockseek/deps.json
+++ b/pkgs/by-name/so/sockseek/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "AngleSharp",
-    "version": "1.7.1",
-    "hash": "sha256-GH/AJ8aNoPixvsUIeTRvZH5T9rmQV+dk1QnpLBz/tGc="
+    "version": "1.8.5",
+    "hash": "sha256-9SZVPXmaiFwuA5ln/NWF2OcxhubhYZMbJfRO+x9u2vs="
   },
   {
     "pname": "EmbedIO",
@@ -11,123 +11,118 @@
   },
   {
     "pname": "Google.Apis",
-    "version": "1.75.0",
-    "hash": "sha256-aenTIlvXuGLLyx2MIEsw6Mwuo2HtlKQkFR1FrMNOvlc="
+    "version": "1.77.0",
+    "hash": "sha256-M14OLFc8sOaTBKyb04uhduqpDg+W7hfYlj+fpME0xos="
   },
   {
     "pname": "Google.Apis.Auth",
-    "version": "1.75.0",
-    "hash": "sha256-c109hW1d9UCLgjvrzGrwDHMSJE6CDVC0oVRiwNIGZW0="
+    "version": "1.77.0",
+    "hash": "sha256-kcGYc4Heb+jZm28MUmc92lKuPTjaZx3F8rUz4mV0sEU="
   },
   {
     "pname": "Google.Apis.Core",
-    "version": "1.75.0",
-    "hash": "sha256-NpdxpoTgHBXtT1avkf+tbTXQ/yhrGHUwSPBALgiVVNk="
+    "version": "1.77.0",
+    "hash": "sha256-9WDQf7jTbO0rDYx3P/rvhi4FxN7z7LbxnjNd3QYgfik="
   },
   {
     "pname": "Google.Apis.YouTube.v3",
-    "version": "1.75.0.4207",
-    "hash": "sha256-1SXH24vkIlfPs2jBmluHiwQLz4IYDPMzpAICsRIHAsg="
+    "version": "1.77.0.4302",
+    "hash": "sha256-HVwatSNd9v/5GOa98P1y6gWR7lHRFAr9r3v/x/LJeIg="
   },
   {
     "pname": "HtmlAgilityPack",
-    "version": "1.12.4",
-    "hash": "sha256-58ohjvtRXFwfY46Hny9GWL2r6KwZzkJWHFXwIWjkaHU="
+    "version": "1.13.1",
+    "hash": "sha256-/D9UnhyG7/HubnrYcqfA9awhzuCT0PYG+CcLPpN6/M4="
   },
   {
     "pname": "Markdig",
-    "version": "1.3.2",
-    "hash": "sha256-rlIUsV0QBtkdXHsWvJAREQr5XYNQWOGKMOgOKMJ48Zo="
+    "version": "1.4.0",
+    "hash": "sha256-vdhDU6P0mfmJ8xEbM6zuvZQ0+KBpyos9oqBl8iMOe68="
   },
   {
     "pname": "Microsoft.AspNetCore.Connections.Abstractions",
-    "version": "10.0.10",
-    "hash": "sha256-S8Urk08R487vfOxoTQXIUS43GRW1UeLJY6JdRiE8mbE="
+    "version": "10.0.13",
+    "hash": "sha256-vKTgFWsav/5jScnDTB+J8YCYQXECA1pFoYvPaeP5NGI="
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Connections.Client",
-    "version": "10.0.10",
-    "hash": "sha256-uWOH5c2SpNNZGnHnf2H3PU1YBA5hPxDOx7rrTjYZrm0="
+    "version": "10.0.13",
+    "hash": "sha256-Qcp0r0rqHlxeUDc8Weafyr8LJNG5i6RI4ShaTJIrxqY="
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Connections.Common",
-    "version": "10.0.10",
-    "hash": "sha256-m5wrd09PUVJREmNlIlhW1Rhb3gaBWOV6FpIuAUsFlnc="
+    "version": "10.0.13",
+    "hash": "sha256-qaVCnuSzm+1mQvkcQfchKkC4SQuZBcxMMmBaU9Zx518="
   },
   {
     "pname": "Microsoft.AspNetCore.OpenApi",
-    "version": "10.0.10",
-    "hash": "sha256-Mbr8+mzZKu3iq5R4TbNY8r39bZI34SWWd7DfUHg2ETk="
+    "version": "10.0.13",
+    "hash": "sha256-NV0Sl/TvAg8WqRpEgiEw0PsU1znOU6vUToH5h49Dj9M="
   },
   {
     "pname": "Microsoft.AspNetCore.SignalR.Client",
-    "version": "10.0.10",
-    "hash": "sha256-cyrsSyHhA3Jkm5TqBeHWNHGKe4srgokll8c2QD5icXc="
+    "version": "10.0.13",
+    "hash": "sha256-z6cvyvDfYCne4/LHadurxIpU8DNsg7blsTHOudFfaf8="
   },
   {
     "pname": "Microsoft.AspNetCore.SignalR.Client.Core",
-    "version": "10.0.10",
-    "hash": "sha256-Oc7/NAC70alf1MFnkbUGYma9k13PY/PkZAonigeAbE8="
+    "version": "10.0.13",
+    "hash": "sha256-pMRFe+sH5P6Y7TR23OzPgD/Dmk4vXh2oJ99r+7M8AM4="
   },
   {
     "pname": "Microsoft.AspNetCore.SignalR.Common",
-    "version": "10.0.10",
-    "hash": "sha256-AsVOpfpfsuEPHoJbbdZ+PGZYF8oV76hhxfMQJPsclPg="
+    "version": "10.0.13",
+    "hash": "sha256-X2Fh6+C3cdxMdw4f8G1LzBNSpFRbwGHg2wJIjIbwP+g="
   },
   {
     "pname": "Microsoft.AspNetCore.SignalR.Protocols.Json",
-    "version": "10.0.10",
-    "hash": "sha256-p4RNZuT8C5OVpn27sAD3yxvW+afPRHBHooAa1UgpsT0="
+    "version": "10.0.13",
+    "hash": "sha256-I6n1/s/xmiKzBDwgwA1j81z9/UJnsWKkCV84lZ/avlg="
   },
   {
     "pname": "Microsoft.Extensions.ApiDescription.Server",
-    "version": "10.0.10",
-    "hash": "sha256-xJR7wIPz1UIBkk6CobxoheUMil4pttWr4RvGsteAjuc="
+    "version": "10.0.13",
+    "hash": "sha256-j99VW8Kv9WDBTaXsfpoL5n6yRJuKZiiQ7IqSAKJVJjY="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.10",
-    "hash": "sha256-SZDbEORdMQa+Zg9F29lP5By7jaT5b9XLj8LAx7j1EZA="
+    "version": "10.0.13",
+    "hash": "sha256-iQsWb83BNHtt652J0ljhJvn4X0/QV9A4zzYf9gSmwzg="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.10",
-    "hash": "sha256-2r+Qvd0u3zODfQ1NAL+qu+W5XGaqJjm31bG6SGJKZn0="
+    "version": "10.0.13",
+    "hash": "sha256-Z2+btHojrzSfhbb0X3HXpjTbYKcbXJ83DQNyFajzrIw="
   },
   {
     "pname": "Microsoft.Extensions.Features",
-    "version": "10.0.10",
-    "hash": "sha256-IxMFQcDTpFaikMgve7AcDwwIOcEpz2AFym7G2H5hlhg="
+    "version": "10.0.13",
+    "hash": "sha256-k2N24isy6Ypoqa4TZXfM0r+8TzcsCQvZN7pyfv+cl84="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.10",
-    "hash": "sha256-Cw8ASciR8mlMNLWJ5Mmn/k6SqLS12lN+G8tyPOq/PtQ="
+    "version": "10.0.13",
+    "hash": "sha256-q8IVivjMCdtveXC/p+NIoAHLIGktkH2sYtcseF0rz10="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.10",
-    "hash": "sha256-mcqRSYG3QtBlCAUbx7MmaSvG6KKtAFx+E1Z4dAWoTWY="
+    "version": "10.0.13",
+    "hash": "sha256-jAn0MoqAFxa4mXcH+1ZwE9sZOTW0755piXyD3JxWyLE="
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.10",
-    "hash": "sha256-S4kPHsyGWpCtmdj+S/IUnZOqYAA3RhhZw76WWq6Qswg="
+    "version": "10.0.13",
+    "hash": "sha256-2IXVR6Nzd0E94EBm+/mE3kA1m4dwGPJMOukMCyLgPs4="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.10",
-    "hash": "sha256-qOKbxamHl3b+fbpLQs3Ajnga4cz1e50SzQQCrXyo8cc="
+    "version": "10.0.13",
+    "hash": "sha256-el8dy8xue5TLPnwY0irO9YI5Sf6UtAdq0g/wVzIsbm8="
   },
   {
     "pname": "Microsoft.OpenApi",
-    "version": "2.0.0",
-    "hash": "sha256-8eiM3Mx4Hx1etx52RlczoHG2z9XIpWgu2LQtWSt086k="
-  },
-  {
-    "pname": "Microsoft.OpenApi",
-    "version": "2.9.0",
-    "hash": "sha256-UO+1ML9UJrbefKszIgnX7sxAtfX4FLU0jLqMhi/KOyk="
+    "version": "2.12.2",
+    "hash": "sha256-OjW4VjHhx7h3thJEypPgQvaiScouBV/Vw9krVPGyR6k="
   },
   {
     "pname": "Newtonsoft.Json",
@@ -151,8 +146,13 @@
   },
   {
     "pname": "Spectre.Console",
-    "version": "0.54.0",
-    "hash": "sha256-qlZQkT5KzACqJ1bLgBOylq9qO0L7XCh/RY8L8PnkpcU="
+    "version": "0.57.2",
+    "hash": "sha256-ORLa6NVkaski0XYP4Mg+BtxO7kuIZNOOGFG1uJHrwww="
+  },
+  {
+    "pname": "Spectre.Console.Ansi",
+    "version": "0.57.2",
+    "hash": "sha256-pL8hSDbW0Cy9jpr9HKsfUPzY1WvWP7l0VndwpxHWjCw="
   },
   {
     "pname": "SpotifyAPI.Web",
@@ -186,7 +186,7 @@
   },
   {
     "pname": "YoutubeExplode",
-    "version": "6.6.1",
-    "hash": "sha256-0DEDQ132i9jhln2fKVfJBHa8+zUmpwZLg9UknTQyeAM="
+    "version": "6.6.2",
+    "hash": "sha256-NlFkK9hOuq6okF8kVTywXw9jW4emLXbi+T9u42vKQ/c="
   }
 ]
diff --git a/pkgs/by-name/so/sockseek/package.nix b/pkgs/by-name/so/sockseek/package.nix
index 8bab718ddaac..102d17f2b4b8 100644
--- a/pkgs/by-name/so/sockseek/package.nix
+++ b/pkgs/by-name/so/sockseek/package.nix
@@ -10,7 +10,7 @@
   lib,
 }:
 let
-  version = "3.0.5";
+  version = "3.0.6";
 in
 buildDotnetModule {
   pname = "sockseek";
@@ -20,7 +20,7 @@ buildDotnetModule {
     owner = "fiso64";
     repo = "sockseek";
     rev = "v${version}";
-    hash = "sha256-ao+N9HASVDTk5fh5ikTABQdNYi6czyyKW3jeyJdw+bY=";
+    hash = "sha256-9qdMJawjc9BmLaMFCctP9Pj/Cjpk/NbICMRttmmO21I=";
   };
 
   strictDeps = true;
@@ -40,6 +40,7 @@ buildDotnetModule {
   ];
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
   dotnetBuildFlags = [
     "--property:OpenApiGenerateDocuments=false"
   ];
@@ -51,5 +52,6 @@ buildDotnetModule {
     license = lib.licenses.agpl3Plus;
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.kfears ];
+    mainProgram = "sockseek";
   };
 }
