From: "Nikita Pedorich" <pedorich.n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] recyclarr: 8.8.1 -> 9.0.0
Date: Tue, 08 Dec 2026 13:04:48 +0000
Message-ID: <599235.patch.8e0517aa782b@nixpkgs.nixlore.dev>
In-Reply-To: <599235@nixpkgs.nixlore.dev>
References: <599235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599235/commits/8e0517aa782b8b4e03d4591d9a399a61392159aa
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenCode (opencode-go/deepseek-v4.1-flash)
---
 doc/release-notes/rl-2705.section.md  |   5 +
 pkgs/by-name/re/recyclarr/deps.json   | 536 ++++++++++++++++++++++----
 pkgs/by-name/re/recyclarr/package.nix |  18 +-
 3 files changed, 475 insertions(+), 84 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 1398cd082f29..fd116a78a222 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -58,6 +58,11 @@
   The GNOME Shell extension requires GNOME Shell 51.
   On first start, the daemon offers to migrate the existing history to one of the new storage backends (text or SQLite, optionally encrypted); declining the dialog keeps the current format.
 
+- `recyclarr` has been updated from 8.8.1 to 9.0.0, which contains breaking changes.
+  The CLI no longer accepts `--config`, and configuration files are read from the `configs` directory instead.
+  `services.recyclarr` writes its generated configuration to the new location, so no manual migration required.
+  See the [upstream upgrade guide](https://recyclarr.dev/guide/upgrade-guide/v9.0/) for details.
+
 ## Other Notable Changes {#sec-nixpkgs-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/re/recyclarr/deps.json b/pkgs/by-name/re/recyclarr/deps.json
index e90aab4a6d7a..f708b98b21e8 100644
--- a/pkgs/by-name/re/recyclarr/deps.json
+++ b/pkgs/by-name/re/recyclarr/deps.json
@@ -19,115 +19,335 @@
     "version": "3.10.5",
     "hash": "sha256-KWHRr9d8Kga6YNDCiU6T71B9dSFIgbzS51huxprHUsY="
   },
+  {
+    "pname": "Cronos",
+    "version": "0.13.0",
+    "hash": "sha256-ZhLGYF3D0W9hMFLaPFsiup6AwIJTzMXJG7QLTDoJOfc="
+  },
+  {
+    "pname": "DotNext",
+    "version": "6.13.0",
+    "hash": "sha256-sTWKtBoW5nlmzWRjp2QnGe1JfODAvda5nNSTgRFvce8="
+  },
+  {
+    "pname": "DotNext.Threading",
+    "version": "6.13.0",
+    "hash": "sha256-6ErzodbhnbWzatV9yt1Glbz5KkBS9u26NEbUzCzadJU="
+  },
+  {
+    "pname": "FastEndpoints",
+    "version": "9.0.0",
+    "hash": "sha256-co3r8gR9YeHMtAaRAY0PBloZF1Xawta/7ZuMpUOVJfI="
+  },
+  {
+    "pname": "FastEndpoints.Attributes",
+    "version": "9.0.0",
+    "hash": "sha256-+AgBDLzq0BHJD/34PFC2yBjaqmYTUNzBzSqPH5AVJYc="
+  },
+  {
+    "pname": "FastEndpoints.Core",
+    "version": "9.0.0",
+    "hash": "sha256-BbskhEzSsVmLpHlb8nFUcMLecwpVLrt0+y9Y61VxUtY="
+  },
+  {
+    "pname": "FastEndpoints.JobQueues",
+    "version": "9.0.0",
+    "hash": "sha256-suqhsFH87cQLLju+Ei23Lr1CtHlfUnAGiUV+jhaQ6ds="
+  },
+  {
+    "pname": "FastEndpoints.Messaging",
+    "version": "9.0.0",
+    "hash": "sha256-DCjC1FoOI6hUQKLeQbJPqSB3qJ+YxkqhSs1pbNZCDR4="
+  },
+  {
+    "pname": "FastEndpoints.Messaging.Core",
+    "version": "9.0.0",
+    "hash": "sha256-vkAZM3E3lrKuSp3Cm/uSCbh71M336Do1qHlsRNAO+MY="
+  },
+  {
+    "pname": "FastEndpoints.OpenApi",
+    "version": "9.0.0",
+    "hash": "sha256-z3cWuNhFh7ZB8Ht26edryQyqzSR3iiQxAyjD4MLPcEA="
+  },
   {
     "pname": "FluentValidation",
-    "version": "12.1.1",
-    "hash": "sha256-lyAUmtH266O3GsYQUwNKjeDM2Fq3vs8EsQRxT5AxVRs="
+    "version": "12.2.0",
+    "hash": "sha256-hytCohgfVl4tG+rf3yC2zLBrW0c5gK0SAPROTb7uxqU="
   },
   {
     "pname": "GitVersion.MsBuild",
-    "version": "6.8.2",
-    "hash": "sha256-sNIM4WyG6dShpE26+AgRoxTc8GpTHqbsKJJEe2UYYi4="
+    "version": "7.0.1",
+    "hash": "sha256-ZOYxLaMfsGdwJBP6nfA7zXDJWSJDn6FdJ6pJWQJpDNM="
   },
   {
-    "pname": "JetBrains.Annotations",
-    "version": "2026.2.0",
-    "hash": "sha256-409CskrdaICXUplGs9sNplfTJfYElllVwIQwoDWfdmk="
+    "pname": "Google.Protobuf",
+    "version": "3.30.1",
+    "hash": "sha256-JbsYm/b/qZdxG9grkE0dy9pnWkbOIxZy6WLT34qwpHU="
   },
   {
-    "pname": "Microsoft.Extensions.Configuration",
-    "version": "10.0.13",
-    "hash": "sha256-Abrl7BvkEKPGnB94Ehl+dRsBe/0o/j07MD6KLUdxGqE="
+    "pname": "Grpc.Core.Api",
+    "version": "2.70.0",
+    "hash": "sha256-ChN4sEBtz78sKoVMr3UY+1zsNe/Wm6I8pmaKISofVj8="
+  },
+  {
+    "pname": "Grpc.Net.Client",
+    "version": "2.70.0",
+    "hash": "sha256-THt2IXw/iMasq7kihCwEMtFo3urygINt/IR4XPjqOKM="
+  },
+  {
+    "pname": "Grpc.Net.Common",
+    "version": "2.70.0",
+    "hash": "sha256-6SuGfGOa9aKbEsPvBQc/HdoHMeQIP0AndjxK5PCp7WU="
+  },
+  {
+    "pname": "Humanizer.Core",
+    "version": "2.14.1",
+    "hash": "sha256-EXvojddPu+9JKgOG9NSQgUTfWq1RpOYw7adxDPKDJ6o="
+  },
+  {
+    "pname": "Humanizer.Core",
+    "version": "3.0.10",
+    "hash": "sha256-mflSENjDof1Av9M9RLGEQcl4V4keVfH3qIxy/uxJ6FE="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.OpenApi",
+    "version": "11.0.0",
+    "hash": "sha256-Y0VBsnnXsVmWEpo6O8PPBGwg0uW3mqxtRafN2ZNYIFI="
+  },
+  {
+    "pname": "Microsoft.Build.Framework",
+    "version": "17.11.48",
+    "hash": "sha256-aGt5pBTpQxxPT+UYlone+8jQJQIEVAAtgy0ygifwFaw="
+  },
+  {
+    "pname": "Microsoft.Build.Framework",
+    "version": "18.9.6",
+    "hash": "sha256-SfI7oblzSF+GgTbto5QGG7idQnwa+RKg//oMlgcuYJ0="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Analyzers",
+    "version": "5.12.0",
+    "hash": "sha256-qhpL4GJXj1/h7A+rdItWAtOnjb42cFle6y1CwFx9Rj8="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Common",
+    "version": "5.9.0",
+    "hash": "sha256-d+/UcVwkyM1rNvm5KYCi9ahuSntTZI1PHKO3mjkzpCk="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp",
+    "version": "5.9.0",
+    "hash": "sha256-dgLD26oSImjzsmxswN0C65Ik3qlELtJ69cP+VtZDmT8="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp.Workspaces",
+    "version": "5.9.0",
+    "hash": "sha256-9WizfN0kN3GU/yDlF5aNrof5rcAwj1kkpjvFmi/Iba8="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.NetAnalyzers",
+    "version": "11.0.100",
+    "hash": "sha256-s7Jvj3vCg1Hp9EL/ocKdJOMhI0WpjM5zJAA5ZlNqt3Y="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Workspaces.Common",
+    "version": "5.9.0",
+    "hash": "sha256-+H8ST1fRd7NMoxaOEr8XgQUASM/ehOoOnjIH38HVkh4="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Workspaces.MSBuild",
+    "version": "5.9.0",
+    "hash": "sha256-L4y0KCb0jjPcDhjBrqTM1+8MmiCES/3aNmWnYsRJ7xE="
+  },
+  {
+    "pname": "Microsoft.Data.Sqlite.Core",
+    "version": "11.0.0",
+    "hash": "sha256-TOckD8u12+rCwnhKo5vx3uM0+J1oTsXTfeeu81RLPb4="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore",
+    "version": "11.0.0",
+    "hash": "sha256-0YHZDurCCzU7jSmx+rf2izYoC/i2qLzcS1yFg6QpnpY="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Abstractions",
+    "version": "11.0.0",
+    "hash": "sha256-eVTbL1vHTXiywiLCbJvb5zUduRHgiG5IFg2YThE9Q4w="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Analyzers",
+    "version": "11.0.0",
+    "hash": "sha256-b4LdqlF+EWiPTxyh7hD1S/V9HkT/3e2PgyXbniRps80="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Design",
+    "version": "11.0.0",
+    "hash": "sha256-Q9ucYFPrrmGH1aizDzxIEVIeYu5NpnvPRXTH9hHP9WA="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Relational",
+    "version": "11.0.0",
+    "hash": "sha256-Jzm7X9/GCK7GnWqk6bv2ZenWdVF5QO/dq0gV+zGXoKc="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Sqlite",
+    "version": "11.0.0",
+    "hash": "sha256-rRx9WYiHL+Daq4zKZtpkqpWMRif4aWE6WGUkzXmgEwM="
+  },
+  {
+    "pname": "Microsoft.EntityFrameworkCore.Sqlite.Core",
+    "version": "11.0.0",
+    "hash": "sha256-1bNf2tjXxuO/LrX2Ptj6tlClVjpHkX/pSDL3EKSFSSY="
   },
   {
-    "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.13",
-    "hash": "sha256-MyfkDhCLTWVQ1rTkc3BGZ4+6ZTDcSCEt2O9zxSxe5L8="
+    "pname": "Microsoft.Extensions.ApiDescription.Server",
+    "version": "11.0.0",
+    "hash": "sha256-t8SpxME6wsYXyHf425T2uMdHmu8PQn/8QFYHUPQcC7U="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration",
+    "version": "11.0.0",
+    "hash": "sha256-671tFJZwfnbsh+9TZh1lQW6T0VK7rwr9xuEluQVu6i8="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
-    "version": "10.0.13",
-    "hash": "sha256-Hh4TDdq7omxU1DOVBMP2WKd/N2kwUZITGEPJbBzRSdY="
+    "version": "11.0.0",
+    "hash": "sha256-JkEtdLlcdP1W95Zp1G+UGFg0X0yvGrmx24pCpraMLck="
   },
   {
-    "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.13",
-    "hash": "sha256-iQsWb83BNHtt652J0ljhJvn4X0/QV9A4zzYf9gSmwzg="
+    "pname": "Microsoft.Extensions.Configuration.FileExtensions",
+    "version": "11.0.0",
+    "hash": "sha256-ZNtNNv3NOzdlEWuSLrKeX6zg9bDoPfuTqOonreX9xPg="
   },
   {
-    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.13",
-    "hash": "sha256-Z2+btHojrzSfhbb0X3HXpjTbYKcbXJ83DQNyFajzrIw="
+    "pname": "Microsoft.Extensions.DependencyInjection",
+    "version": "11.0.0",
+    "hash": "sha256-TFlRVeUCPzcEZH2wYWZdvZNUxO3QmIP3dI7BnyRDY/U="
   },
   {
-    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.9",
-    "hash": "sha256-YzQpGAsrjLU18s016LmM7DMJKml0MzKl1bPPYJ/erEk="
+    "pname": "Microsoft.Extensions.DependencyModel",
+    "version": "11.0.0",
+    "hash": "sha256-vWDTHBJrPPM89Hs5HduvSy3Y5BxJPpLvvJDvWXaHRkM="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics",
-    "version": "10.0.13",
-    "hash": "sha256-Qs0tlp9s0jAYD6Qej20fJWZ5q4LiVyRVwkQxy0uGlpY="
+    "version": "11.0.0",
+    "hash": "sha256-bYNpLl9EPjNZpKEKWJLJVmvBIoVAAk+nAImECnA/hfY="
   },
   {
-    "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "10.0.13",
-    "hash": "sha256-lcNXBDZdB/bp7h7VY/6/CR/htgOAcBQwlh7FaZye37I="
+    "pname": "Microsoft.Extensions.FileProviders.Physical",
+    "version": "11.0.0",
+    "hash": "sha256-3ep3iK+se6WHMLH8kI87ut6jgLFp57HCmujXtiTxqZY="
   },
   {
-    "pname": "Microsoft.Extensions.Http",
-    "version": "10.0.13",
-    "hash": "sha256-gtO5VdcEToNjA0aqZuMWpcAgVMzjWUHyZxUhlHVTc9A="
+    "pname": "Microsoft.Extensions.FileSystemGlobbing",
+    "version": "11.0.0",
+    "hash": "sha256-MLzCIE2cJ3VmYgWOlAxuZl1H6GtG3syqWthEeR/t5Ug="
   },
   {
-    "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.13",
-    "hash": "sha256-q8IVivjMCdtveXC/p+NIoAHLIGktkH2sYtcseF0rz10="
+    "pname": "Microsoft.Extensions.Hosting.Systemd",
+    "version": "11.0.0",
+    "hash": "sha256-Cw4Pq1NfA5yCEM6njv8Nub0xS/26ZwZRgFpxeO9yUTc="
   },
   {
-    "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.13",
-    "hash": "sha256-jAn0MoqAFxa4mXcH+1ZwE9sZOTW0755piXyD3JxWyLE="
+    "pname": "Microsoft.Extensions.Hosting.WindowsServices",
+    "version": "11.0.0",
+    "hash": "sha256-6nM2ge75JQRJlCAAOLTgPkoVbDDAM6c+NnJU63nbcOY="
+  },
+  {
+    "pname": "Microsoft.Extensions.Http",
+    "version": "11.0.0",
+    "hash": "sha256-DykvS9azG3wRBbSgzLfgtLjrg0rE7joDN/oABRy6PYU="
   },
   {
-    "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.13",
-    "hash": "sha256-2IXVR6Nzd0E94EBm+/mE3kA1m4dwGPJMOukMCyLgPs4="
+    "pname": "Microsoft.Extensions.Logging",
+    "version": "11.0.0",
+    "hash": "sha256-oT1Vzv1rJXi4xcQNWdjtp7g4xukeA/n7utd1pjFFhto="
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
-    "version": "10.0.13",
-    "hash": "sha256-9eTA1TEMdzFJPoJzysRz7GHROgyj70zG5I78iuzwNxk="
+    "version": "11.0.0",
+    "hash": "sha256-/BL3lsMOiDomHIH8A8b3t1TkyLjyeL6XfFnQc5Ehe3U="
   },
   {
-    "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.13",
-    "hash": "sha256-el8dy8xue5TLPnwY0irO9YI5Sf6UtAdq0g/wVzIsbm8="
+    "pname": "Microsoft.NET.StringTools",
+    "version": "18.9.6",
+    "hash": "sha256-R/dIYS0jMyMLJDNnhvbKz3KnmFaNmsDiEw/MIUlTef4="
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
     "version": "1.1.0",
     "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
   },
+  {
+    "pname": "Microsoft.OpenApi",
+    "version": "3.11.1",
+    "hash": "sha256-i6FjZszBqkzsKmOLO0KzIlMC8UXN4T/57S8zLKiw5b0="
+  },
+  {
+    "pname": "Microsoft.VisualStudio.SolutionPersistence",
+    "version": "1.0.52",
+    "hash": "sha256-KZGPtOXe6Hv8RrkcsgoLKTRyaCScIpQEa2NhNB3iOXw="
+  },
+  {
+    "pname": "Mono.TextTemplating",
+    "version": "3.0.0",
+    "hash": "sha256-VlgGDvgNZb7MeBbIZ4DE2Nn/j2aD9k6XqNHnASUSDr0="
+  },
   {
     "pname": "NETStandard.Library",
-    "version": "1.6.1",
-    "hash": "sha256-iNan1ix7RtncGWC9AjAZ2sk70DoxOsmEOgQ10fXm4Pw="
+    "version": "2.0.3",
+    "hash": "sha256-Prh2RPebz/s8AzHb2sPHg3Jl8s31inv9k+Qxd293ybo="
+  },
+  {
+    "pname": "OpenTelemetry",
+    "version": "1.21.0",
+    "hash": "sha256-TZ9NKrAwTcPLxD3TOF6lKk7qt2MbGnsBXpV+kILsUPs="
+  },
+  {
+    "pname": "OpenTelemetry.Api",
+    "version": "1.21.0",
+    "hash": "sha256-YUmcMN6v16RWbcHsAzY3/yCuTh0ad5PbsHvzV1f2ysE="
+  },
+  {
+    "pname": "OpenTelemetry.Api.ProviderBuilderExtensions",
+    "version": "1.21.0",
+    "hash": "sha256-hqHsKZxxVUNHT1e1vfqQjHEMG76izJbEGLosOxIMSAE="
+  },
+  {
+    "pname": "OpenTelemetry.Exporter.OpenTelemetryProtocol",
+    "version": "1.21.0",
+    "hash": "sha256-us8wZq11zZNYoMcYW2e+pv49GwjwZXUAWysL5/O+y2U="
+  },
+  {
+    "pname": "OpenTelemetry.Exporter.Prometheus.AspNetCore",
+    "version": "1.21.0-beta.1",
+    "hash": "sha256-nwqX7LJFyvCRdW37HOvYMUIMxEOchKeAq5jmrkeUB3Q="
+  },
+  {
+    "pname": "OpenTelemetry.Extensions.Hosting",
+    "version": "1.21.0",
+    "hash": "sha256-8kWNlS8Firprzsq6GjsS/rQsdBPguomfNPy6Q5dGmOA="
+  },
+  {
+    "pname": "Quartz",
+    "version": "4.8.1",
+    "hash": "sha256-eiimmkmIGRRGNTcaw0FKDo4RvUy5gft9MfcYCRJH0iY="
   },
   {
     "pname": "ReactiveUI.Disposables",
-    "version": "8.2.0",
-    "hash": "sha256-olmyT323D8ofetv+hEQsbWpZFR9cyYxD4QsCnqNmtmI="
+    "version": "10.0.0",
+    "hash": "sha256-4iITJ7GWgvvPtQEqA7YvX4y8HA7dU4ghRUUt2YUMOsY="
   },
   {
     "pname": "ReactiveUI.Primitives",
-    "version": "8.2.0",
-    "hash": "sha256-pUsxPdceRbO6kme3SUQ+uyIsEsDg+QPFhtJQcU67U+s="
+    "version": "10.0.0",
+    "hash": "sha256-mB2giMLnLjro7VEPe8VN3ByyI/C53dzyb9t2Ggat6Rk="
   },
   {
     "pname": "ReactiveUI.Primitives.Core",
-    "version": "8.2.0",
-    "hash": "sha256-rT0VOhio4/as2z0hmbnbdno/oTrPLsyAOaOWxI90eQ0="
+    "version": "10.0.0",
+    "hash": "sha256-PwBaXmHUuDm3O+KqL59rZWPYZRuipYslB04YFK6t6xg="
   },
   {
     "pname": "ReferenceTrimmer",
@@ -136,43 +356,93 @@
   },
   {
     "pname": "Refit",
-    "version": "16.3.0",
-    "hash": "sha256-uCSkU7K38PQQxTOEnK6kDj7b8MtC37NKpK2WrNN4zb8="
+    "version": "17.0.0",
+    "hash": "sha256-QMjET5/rt1Qos7zT0/K3eSHxHBKaaakuphAvP4kaCg8="
   },
   {
     "pname": "Refit.HttpClientFactory",
-    "version": "16.3.0",
-    "hash": "sha256-2iXEElQsYwTu92dRXUhzYBGbhMg09x/9TC2cuhmHwZ8="
+    "version": "17.0.0",
+    "hash": "sha256-fP0foX6u9WVD0Tob4blnSNerXzlLlVAQBa/0LaWhBYY="
+  },
+  {
+    "pname": "Refit.Reflection",
+    "version": "17.0.0",
+    "hash": "sha256-46o+ecD1egoOkaReSpTTML+2l2owryLs2Q9v8ee8kG4="
+  },
+  {
+    "pname": "Refitter.MSBuild",
+    "version": "2.4.2",
+    "hash": "sha256-bAtwwo0Jy6gXH405ajTOO8032IiUU6VFs1FhR+W9giE="
   },
   {
     "pname": "Riok.Mapperly",
     "version": "4.3.1",
     "hash": "sha256-d74yBUNIctXpbbJNyWVApH+kV1N3XEQvlo3MFln1oKY="
   },
+  {
+    "pname": "Scalar.AspNetCore",
+    "version": "3.1.1",
+    "hash": "sha256-594ElnI33UUCWLjFZ4asCq6pzz0xEI8bjQjZnhmpyqA="
+  },
   {
     "pname": "Serilog",
     "version": "4.4.0",
     "hash": "sha256-tP4X06ThcDVL6XXtYIhdJyxn4uL9jLL0s3DRO6HNQk8="
   },
+  {
+    "pname": "Serilog.AspNetCore",
+    "version": "11.0.0",
+    "hash": "sha256-RYF2dbH6ikqCG3FM6vatHfW2oSdySa3h4zwHUoi1xn4="
+  },
   {
     "pname": "Serilog.Expressions",
     "version": "5.0.0",
     "hash": "sha256-xpAT8U0pzTvRGa/qBd2M3YOQDD1xgAHCMVN9NEz0L4E="
   },
+  {
+    "pname": "Serilog.Extensions.Hosting",
+    "version": "11.0.0",
+    "hash": "sha256-IVvcjmR72aclitd2zpeDXj6s2KN4aEW5SIfy0KFi3c0="
+  },
+  {
+    "pname": "Serilog.Extensions.Logging",
+    "version": "11.0.0",
+    "hash": "sha256-5f7742lO/CindUcOXvK08vqJKCsXSt2hBi2CofbTJWw="
+  },
+  {
+    "pname": "Serilog.Formatting.Compact",
+    "version": "3.0.0",
+    "hash": "sha256-nejEYqJEMG9P2iFZvbsCUPr5LZRtxbdUTLCI9N71jHY="
+  },
+  {
+    "pname": "Serilog.Settings.Configuration",
+    "version": "11.0.0",
+    "hash": "sha256-OyC5Ds40hBacHbuFfOIZeGOEQU2OXRCuMkNOwQRKw3s="
+  },
   {
     "pname": "Serilog.Sinks.Console",
     "version": "6.1.1",
     "hash": "sha256-CfIg4Us4kSMQAn6rU2rsAeE22g6MpFiZdhoZWySpZeY="
   },
+  {
+    "pname": "Serilog.Sinks.Debug",
+    "version": "3.0.0",
+    "hash": "sha256-7/LmoRF1rUDFhJ47bTRQQFRgSHnZDO8484r3sCGqYvE="
+  },
   {
     "pname": "Serilog.Sinks.File",
     "version": "7.0.0",
     "hash": "sha256-LxZYUoUPkCjIIVarJilnXnqQiMrFNJtoRilmzTNtUjo="
   },
+  {
+    "pname": "Serilog.Sinks.OpenTelemetry",
+    "version": "4.2.0",
+    "hash": "sha256-kCtkpFkYM+ET8zZ6nlxB8u2xW1PJNLvnoc3glqO6e6I="
+  },
   {
     "pname": "Spectre.Console",
-    "version": "0.55.0",
-    "hash": "sha256-YPW3qtPFW2Hud+y6vmZidrD8a42oDJefPW8MIwdb4rs="
+    "version": "0.57.2",
+    "hash": "sha256-ORLa6NVkaski0XYP4Mg+BtxO7kuIZNOOGFG1uJHrwww="
   },
   {
     "pname": "Spectre.Console.Analyzer",
@@ -181,18 +451,88 @@
   },
   {
     "pname": "Spectre.Console.Ansi",
-    "version": "0.55.0",
-    "hash": "sha256-6nV1xQurUlpKCPVkbBcn0YLTaF3vvFFRoCjV+NjYox8="
+    "version": "0.57.2",
+    "hash": "sha256-pL8hSDbW0Cy9jpr9HKsfUPzY1WvWP7l0VndwpxHWjCw="
   },
   {
     "pname": "Spectre.Console.Cli",
-    "version": "0.55.0",
-    "hash": "sha256-VJvGl38caKtrLqc1P8HMG8T2Ny2OgEumZzqk2rUcJNw="
+    "version": "0.57.2",
+    "hash": "sha256-LDJufGmOYckK3pcbr6etHzzEa3RYxBeha4uc8bRqAuQ="
+  },
+  {
+    "pname": "SQLite",
+    "version": "3.53.4",
+    "hash": "sha256-VkHrWOiEKf1z0J/ClL2qYQpumQmfQUHekSpeSqbXc8o="
+  },
+  {
+    "pname": "SQLitePCLRaw.bundle_e_sqlite3",
+    "version": "3.0.5",
+    "hash": "sha256-4yXOYahryjgfvTVIcmRIHhxqOWY1Rv7IIDX6ZhGYwqE="
+  },
+  {
+    "pname": "SQLitePCLRaw.config.e_sqlite3",
+    "version": "3.0.5",
+    "hash": "sha256-HDkIERpKFOiYg5g2vqnE2jkO3GabKXxATekkIqvuOrE="
+  },
+  {
+    "pname": "SQLitePCLRaw.core",
+    "version": "3.0.5",
+    "hash": "sha256-dHa0uOBn2IxMtZijGJO1EQN7iOBcKNUk9LRDP+n2kEg="
+  },
+  {
+    "pname": "SQLitePCLRaw.provider.e_sqlite3",
+    "version": "3.0.5",
+    "hash": "sha256-EMbT2qxDK7OC3aBsNeX3/8zjYYeSFBvZFlZSfwbvWyU="
   },
   {
     "pname": "SuperLinq",
-    "version": "6.4.1",
-    "hash": "sha256-YoWyNzcJkfCI3rfpXDzrhab1HThPJweYKbRmuuDVIYY="
+    "version": "6.5.0",
+    "hash": "sha256-LxXLnl2KeuBmdZNmWnMbIPXfis6FtpEVh2ryxY4Jhp8="
+  },
+  {
+    "pname": "System.Buffers",
+    "version": "4.6.1",
+    "hash": "sha256-sARR6R0Bb77Aka0eNh86cBXh2R1AR/fkinRFWypnPXk="
+  },
+  {
+    "pname": "System.CodeDom",
+    "version": "6.0.0",
+    "hash": "sha256-uPetUFZyHfxjScu5x4agjk9pIhbCkt5rG4Axj25npcQ="
+  },
+  {
+    "pname": "System.Collections.Immutable",
+    "version": "10.0.1",
+    "hash": "sha256-ODbNYiCAQHHvlEnKHqyBRDfR/g7Lh2LfSQ/Zb4fNSeg="
+  },
+  {
+    "pname": "System.Composition",
+    "version": "10.0.1",
+    "hash": "sha256-t6hzhdjJl8XBIAry9auOZEy8jkKy1qDRmrZxO+IsmXQ="
+  },
+  {
+    "pname": "System.Composition.AttributedModel",
+    "version": "10.0.1",
+    "hash": "sha256-7jwCCz7Ajmpj26JPlMxU7YbwgxuIHuPvhhwWF2Nyhdw="
+  },
+  {
+    "pname": "System.Composition.Convention",
+    "version": "10.0.1",
+    "hash": "sha256-eWrZ0FvOnhhayxT193qjUy2f0cwhf01jJazpgfVb3Fk="
+  },
+  {
+    "pname": "System.Composition.Hosting",
+    "version": "10.0.1",
+    "hash": "sha256-plHdjDS7vCYaP7Uasnx1J9arP9dzDFUl9EPelYj0f0Q="
+  },
+  {
+    "pname": "System.Composition.Runtime",
+    "version": "10.0.1",
+    "hash": "sha256-mOQdwuSR9Akrbvgq0Ujr+uDN+vFjNbOi1ucOUspvEhU="
+  },
+  {
+    "pname": "System.Composition.TypedParts",
+    "version": "10.0.1",
+    "hash": "sha256-5jBc/52m2MQxR5+AkauTEGhza4sNXr9An1IPQNkvffA="
   },
   {
     "pname": "System.Data.HashFunction.Core",
@@ -210,14 +550,54 @@
     "hash": "sha256-Zr9Nu3DNW4SXevkoXsP3/K7cTWuKlEj70WzAX8BFAsY="
   },
   {
-    "pname": "System.Reactive",
-    "version": "6.1.0",
-    "hash": "sha256-zACYoZmKxHo0qKY8FOVa7jIsw7dN7WjdXdRRV95qY2Y="
+    "pname": "System.IO.Hashing",
+    "version": "10.0.14",
+    "hash": "sha256-hpF7r7Y0xNBt1/B8X3RRQf6iIPZOE+dldoDoHaxo+UE="
+  },
+  {
+    "pname": "System.Memory",
+    "version": "4.5.5",
+    "hash": "sha256-EPQ9o1Kin7KzGI5O3U3PUQAZTItSbk9h/i4rViN3WiI="
+  },
+  {
+    "pname": "System.Memory",
+    "version": "4.6.3",
+    "hash": "sha256-JgeK63WMmumF6L+FH5cwJgYdpqXrSDcgTQwtIgTHKVU="
+  },
+  {
+    "pname": "System.Numerics.Vectors",
+    "version": "4.6.1",
+    "hash": "sha256-K8UAqG3LAvIDLW2Hf54tbp5KeQgOVyObQZhnnUAx8sc="
+  },
+  {
+    "pname": "System.Reflection.Metadata",
+    "version": "10.0.1",
+    "hash": "sha256-xjAyoQOjVuQUXSop9Uz7/lBHk5b7iukDriEpMpOQFTg="
+  },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "6.0.0",
+    "hash": "sha256-bEG1PnDp7uKYz/OgLOWs3RWwQSVYm+AnPwVmAmcgp2I="
+  },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "6.1.2",
+    "hash": "sha256-X2p/U680Zfkr622oc+vg5JYgbDEzE7mLre5DVaayWTc="
+  },
+  {
+    "pname": "System.ServiceProcess.ServiceController",
+    "version": "11.0.0",
+    "hash": "sha256-k6Kqz63igANCUHdLBTS/EPzxI3ItPLUBPWzc1oUKfbo="
+  },
+  {
+    "pname": "System.Text.Encoding.CodePages",
+    "version": "8.0.0",
+    "hash": "sha256-fjCLQc1PRW0Ix5IZldg0XKv+J1DqPSfu9pjMyNBp7dE="
   },
   {
-    "pname": "System.Reactive.Linq",
-    "version": "6.1.0",
-    "hash": "sha256-7JY4uawjV0gSYvgQ83AkPdRwidPiaYoCw9PpL37j6J8="
+    "pname": "System.Threading.Tasks.Extensions",
+    "version": "4.6.3",
+    "hash": "sha256-GrySx1F6Ah6tfnnQt/PHC+dbzg+sfP47OOFX0yJF/xo="
   },
   {
     "pname": "SystemTextJson.JsonDiffPatch",
@@ -226,8 +606,8 @@
   },
   {
     "pname": "TestableIO.System.IO.Abstractions",
-    "version": "22.3.0",
-    "hash": "sha256-BptZ+v7pxFoC7xlStmBwpuF7+mtgX4oNY2tT2jtltOs="
+    "version": "23.1.0",
+    "hash": "sha256-ODrt4Sace6uFTWQ3A6HgoF6+Buv8ygCoj204ImNs4gM="
   },
   {
     "pname": "TestableIO.System.IO.Abstractions.Extensions",
@@ -236,13 +616,13 @@
   },
   {
     "pname": "TestableIO.System.IO.Abstractions.Wrappers",
-    "version": "22.3.0",
-    "hash": "sha256-EKzGFK1k1OT6h7RtcIW4kaKC0KbAWSzk0LxzoRoLems="
+    "version": "23.1.0",
+    "hash": "sha256-h3yZf1j6+OJqcY86Ju5lpaKMxH+qGTM/pilN+u8hN90="
   },
   {
     "pname": "Testably.Abstractions.FileSystem.Interface",
-    "version": "10.4.0",
-    "hash": "sha256-J5HDHSte+wKZIrVFfP71rjLsN8+jWJCmShX/S2kMiPI="
+    "version": "11.1.0",
+    "hash": "sha256-tpB+O7BiQEMXqkbsXt+dl4YSzXQgcwn4qfkGoukcX/E="
   },
   {
     "pname": "YamlDotNet",
diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
index aee176f5459b..fc1792e67a45 100644
--- a/pkgs/by-name/re/recyclarr/package.nix
+++ b/pkgs/by-name/re/recyclarr/package.nix
@@ -9,16 +9,19 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "recyclarr";
-  version = "8.8.1";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "recyclarr";
     repo = "recyclarr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dPVcpEp7grWDdYYRvK/TZrFXx8FycaZWunG7dZ3d5iI=";
+    hash = "sha256-i8BZwkehqdZ1Sm/2YK/kLrE4IusmOauRnPwSS9R0FvQ=";
   };
 
-  projectFile = "src/Recyclarr.Cli/Recyclarr.Cli.csproj";
+  projectFile = [
+    "src/Recyclarr.Cli/Recyclarr.Cli.csproj"
+    "src/Recyclarr.Server/Recyclarr.Server.csproj"
+  ];
   nugetDeps = ./deps.json;
 
   postPatch = ''
@@ -41,10 +44,13 @@ buildDotnetModule (finalAttrs: {
     "-p:DisableGitVersionTask=true"
   ];
 
-  dotnet-sdk = dotnetCorePackages.sdk_10_0;
-  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+  dotnet-sdk = dotnetCorePackages.sdk_11_0;
+  dotnet-runtime = dotnetCorePackages.aspnetcore_11_0;
 
-  executables = [ "recyclarr" ];
+  executables = [
+    "recyclarr"
+    "recyclarr-server"
+  ];
   makeWrapperArgs = [
     "--prefix"
     "PATH"
