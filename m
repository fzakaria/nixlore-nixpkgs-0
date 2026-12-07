From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archisteamfarm: 6.3.11.7 -> 7.0.0.11
Date: Mon, 07 Dec 2026 22:35:31 +0000
Message-ID: <598982.patch.65f545e2773a@nixpkgs.nixlore.dev>
In-Reply-To: <598982@nixpkgs.nixlore.dev>
References: <598982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598982/commits/65f545e2773ae278175c29537aa3bb032fa3c3d3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changleog: https://github.com/JustArchiNET/ArchiSteamFarm/releases/tag/7.0.0.11
Diff: https://github.com/JustArchiNET/ArchiSteamFarm/compare/6.3.11.7...7.0.0.11
(cherry picked from commit 2de65dd521913672fcee86ae840a7824e26c31bd)
---
 pkgs/by-name/ar/archisteamfarm/deps.json      | 286 ++++++++++--------
 pkgs/by-name/ar/archisteamfarm/package.nix    |  10 +-
 .../ar/archisteamfarm/web-ui/default.nix      |   6 +-
 3 files changed, 166 insertions(+), 136 deletions(-)

diff --git a/pkgs/by-name/ar/archisteamfarm/deps.json b/pkgs/by-name/ar/archisteamfarm/deps.json
index 0a656462d05e..529341040154 100644
--- a/pkgs/by-name/ar/archisteamfarm/deps.json
+++ b/pkgs/by-name/ar/archisteamfarm/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "AngleSharp",
-    "version": "1.8.6",
-    "hash": "sha256-mwlYgLKSPFllosNSqik8+Yhr7ezZL6NI0wfUK6obsI0="
+    "version": "1.11.0",
+    "hash": "sha256-SOFaHl4oxbP3AHE1xH4hgXvmHGbGoMKs7W8HRaFTMC0="
   },
   {
     "pname": "CryptSharpStandard",
@@ -281,8 +281,8 @@
   },
   {
     "pname": "Markdig.Signed",
-    "version": "1.5.0",
-    "hash": "sha256-TIVT4p+xBuxXpz63/6F8u3b2wmFDHwzSaPZDIOuvsPY="
+    "version": "1.6.0",
+    "hash": "sha256-RX5fMyDFDcubGxJoCI97thFL1DdQF69WQB9UCCoSkko="
   },
   {
     "pname": "Microsoft.ApplicationInsights",
@@ -291,8 +291,13 @@
   },
   {
     "pname": "Microsoft.AspNetCore.OpenApi",
-    "version": "10.0.14",
-    "hash": "sha256-apfyJFWq5DvIZkcs8dTP3LxNZSCRwYfwKgIpbeM69g8="
+    "version": "11.0.0",
+    "hash": "sha256-Y0VBsnnXsVmWEpo6O8PPBGwg0uW3mqxtRafN2ZNYIFI="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.WebUtilities",
+    "version": "11.0.0",
+    "hash": "sha256-Fm4/udV5sOweUPr78tsdDUofa+7q83CnlnCNLasPeoA="
   },
   {
     "pname": "Microsoft.Bcl.Cryptography",
@@ -306,8 +311,8 @@
   },
   {
     "pname": "Microsoft.CodeCoverage",
-    "version": "18.10.1",
-    "hash": "sha256-j6kLSrn2sJA6sUf+tcDAfwI9maDTjU5+xZl7qd+5pEA="
+    "version": "18.10.2",
+    "hash": "sha256-KSzzWfnIJeOmi4f1w9CY75eneI0GJ2XdESKtmCKQhn0="
   },
   {
     "pname": "Microsoft.DiaSymReader",
@@ -316,38 +321,43 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
-    "version": "10.0.0",
-    "hash": "sha256-MsLskVPpkCvov5+DWIaALCt1qfRRX4u228eHxvpE0dg="
+    "version": "11.0.0",
+    "hash": "sha256-671tFJZwfnbsh+9TZh1lQW6T0VK7rwr9xuEluQVu6i8="
   },
   {
-    "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.0",
-    "hash": "sha256-GcgrnTAieCV7AVT13zyOjfwwL86e99iiO/MiMOxPGG0="
+    "pname": "Microsoft.Extensions.Configuration.Binder",
+    "version": "11.0.0",
+    "hash": "sha256-JkEtdLlcdP1W95Zp1G+UGFg0X0yvGrmx24pCpraMLck="
   },
   {
-    "pname": "Microsoft.Extensions.Configuration.Binder",
-    "version": "10.0.0",
-    "hash": "sha256-YSiWoA3VQR22k6+bSEAUqeG7UDzZlJfHWDTubUO5V8U="
+    "pname": "Microsoft.Extensions.Configuration.CommandLine",
+    "version": "11.0.0",
+    "hash": "sha256-Z3YGstQyp3A8KSQdY3UVA6jYaW7P1n56i781aCjp1bY="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.EnvironmentVariables",
-    "version": "10.0.0",
-    "hash": "sha256-UayfeqrAmNyfOkuhcBKfj8UpjQqV/ZMqWrDyxCSG1MA="
+    "version": "11.0.0",
+    "hash": "sha256-Dm12/9mbyC3r8skQYPagU9PWoQElhoPNYr5q5BH3Dho="
   },
   {
-    "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.0",
-    "hash": "sha256-LYm9hVlo/R9c2aAKHsDYJ5vY9U0+3Jvclme3ou3BtvQ="
+    "pname": "Microsoft.Extensions.Configuration.FileExtensions",
+    "version": "11.0.0",
+    "hash": "sha256-ZNtNNv3NOzdlEWuSLrKeX6zg9bDoPfuTqOonreX9xPg="
   },
   {
-    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.0",
-    "hash": "sha256-9iodXP39YqgxomnOPOxd/mzbG0JfOSXzFoNU3omT2Ps="
+    "pname": "Microsoft.Extensions.Configuration.Json",
+    "version": "11.0.0",
+    "hash": "sha256-b42q3Ku4qqvpBBYwMqoKzKcA+gnyVQbqZFFOqN1SlAY="
   },
   {
-    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "8.0.0",
-    "hash": "sha256-75KzEGWjbRELczJpCiJub+ltNUMMbz5A/1KQU+5dgP8="
+    "pname": "Microsoft.Extensions.Configuration.UserSecrets",
+    "version": "11.0.0",
+    "hash": "sha256-tAUI6ddhmvsNFJl3Sj0FNC8Y3BTvvrtGzgy7VSXmh/4="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection",
+    "version": "11.0.0",
+    "hash": "sha256-TFlRVeUCPzcEZH2wYWZdvZNUxO3QmIP3dI7BnyRDY/U="
   },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
@@ -355,54 +365,59 @@
     "hash": "sha256-dbMT/THhkYtvENQvdRMnPrn7lKXxpPKjWQlG1HbvaS8="
   },
   {
-    "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "10.0.0",
-    "hash": "sha256-cix7QxQ/g3sj6reXu3jn0cRv2RijzceaLLkchEGTt5E="
+    "pname": "Microsoft.Extensions.Diagnostics",
+    "version": "11.0.0",
+    "hash": "sha256-bYNpLl9EPjNZpKEKWJLJVmvBIoVAAk+nAImECnA/hfY="
   },
   {
-    "pname": "Microsoft.Extensions.FileProviders.Abstractions",
-    "version": "10.0.0",
-    "hash": "sha256-CHDs2HCN8QcfuYQpgNVszZ5dfXFe4yS9K2GoQXecc20="
+    "pname": "Microsoft.Extensions.FileProviders.Physical",
+    "version": "11.0.0",
+    "hash": "sha256-3ep3iK+se6WHMLH8kI87ut6jgLFp57HCmujXtiTxqZY="
   },
   {
-    "pname": "Microsoft.Extensions.Hosting.Abstractions",
-    "version": "10.0.0",
-    "hash": "sha256-Sub3Thay/+eR84cEODk/nPh1oYIYtawvDX6r0duReqo="
+    "pname": "Microsoft.Extensions.FileSystemGlobbing",
+    "version": "11.0.0",
+    "hash": "sha256-MLzCIE2cJ3VmYgWOlAxuZl1H6GtG3syqWthEeR/t5Ug="
+  },
+  {
+    "pname": "Microsoft.Extensions.Hosting",
+    "version": "11.0.0",
+    "hash": "sha256-c65cPTPIXF3GkWcOmQzAHPIDR/MY+2LqZR+msXrqcYQ="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.0",
-    "hash": "sha256-P+zPAadLL63k/GqK34/qChqQjY9aIRxZfxlB9lqsSrs="
+    "version": "11.0.0",
+    "hash": "sha256-oT1Vzv1rJXi4xcQNWdjtp7g4xukeA/n7utd1pjFFhto="
   },
   {
-    "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.0",
-    "hash": "sha256-BnhgGZc01HwTSxogavq7Ueq4V7iMA3wPnbfRwQ4RhGk="
+    "pname": "Microsoft.Extensions.Logging.Configuration",
+    "version": "11.0.0",
+    "hash": "sha256-2W57ohN/0jhMVS7VgbDpGlL1nJKETcxv/vbRQRZGKk8="
   },
   {
-    "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "8.0.0",
-    "hash": "sha256-Jmddjeg8U5S+iBTwRlVAVLeIHxc4yrrNgqVMOB7EjM4="
+    "pname": "Microsoft.Extensions.Logging.Console",
+    "version": "11.0.0",
+    "hash": "sha256-KD6YZy1dfkiibadtaQCMZcgxOd/+eR3KB3jhs3n4oOw="
   },
   {
-    "pname": "Microsoft.Extensions.Logging.Configuration",
-    "version": "10.0.0",
-    "hash": "sha256-7/TWO1aq8hdgbcTEKDBWIjgSC9KpFN3kRnMX+12bOkU="
+    "pname": "Microsoft.Extensions.Logging.Debug",
+    "version": "11.0.0",
+    "hash": "sha256-8qbv/3QiIOWQ7wFORq5hlsvSN+u1LZBw8erctQqm+jc="
   },
   {
-    "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.0",
-    "hash": "sha256-j5MOqZSKeUtxxzmZjzZMGy0vELHdvPraqwTQQQNVsYA="
+    "pname": "Microsoft.Extensions.Logging.EventLog",
+    "version": "11.0.0",
+    "hash": "sha256-2xuDVND0dPM+5c6RLptKvmn7ipcJUVhzs+OMmIT1r3E="
   },
   {
-    "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
-    "version": "10.0.0",
-    "hash": "sha256-XGAs5DxMvWnmjX8dqRwKY0vsuS40SHvsfJqB1rO4L7k="
+    "pname": "Microsoft.Extensions.Logging.EventSource",
+    "version": "11.0.0",
+    "hash": "sha256-PiZ48Q7zXUJ4kRIqq/jWYcRZUXaEpUWdmUWZqXS2+/Q="
   },
   {
-    "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.0",
-    "hash": "sha256-Dup08KcptLjlnpN5t5//+p4n8FUTgRAq4n/w1s6us+I="
+    "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
+    "version": "11.0.0",
+    "hash": "sha256-/BL3lsMOiDomHIH8A8b3t1TkyLjyeL6XfFnQc5Ehe3U="
   },
   {
     "pname": "Microsoft.IdentityModel.Abstractions",
@@ -424,15 +439,20 @@
     "version": "8.23.0",
     "hash": "sha256-Tkkc4HFS/Fw6Z6jqUKuI8TSLGYutTs+r1mAvXuJQ6fc="
   },
+  {
+    "pname": "Microsoft.Net.Http.Headers",
+    "version": "11.0.0",
+    "hash": "sha256-+nrSjdu6tz8PtYMShxx1Y3rVNk3yrq+gqWyn2j1TRRs="
+  },
   {
     "pname": "Microsoft.NET.Test.Sdk",
-    "version": "18.10.1",
-    "hash": "sha256-12rO5bWnSE7xdrZg4zgRxu8/M4vUdR46ov0xiz2y/P4="
+    "version": "18.10.2",
+    "hash": "sha256-rHLNEi4b8cy2bFTomt+CPIgu4Qw2cHlRQUSQ7jI++Ic="
   },
   {
     "pname": "Microsoft.OpenApi",
-    "version": "2.12.2",
-    "hash": "sha256-OjW4VjHhx7h3thJEypPgQvaiScouBV/Vw9krVPGyR6k="
+    "version": "3.11.0",
+    "hash": "sha256-lbn3Vk2/hYpo70I3ygNO3NCdhlHeqJuU//h6dPaRxBk="
   },
   {
     "pname": "Microsoft.Testing.Extensions.CodeCoverage",
@@ -441,18 +461,18 @@
   },
   {
     "pname": "Microsoft.Testing.Extensions.Telemetry",
-    "version": "2.5.1",
-    "hash": "sha256-oUfepzPeFMcOISetmTpWPKNSytXI6TCrpyf+TATzjZQ="
+    "version": "2.5.3",
+    "hash": "sha256-PMQT8dhmfWkVem/2SwEKVb0gjoJ9ygkKxC0ad8BcwAQ="
   },
   {
     "pname": "Microsoft.Testing.Extensions.TrxReport",
-    "version": "2.5.1",
-    "hash": "sha256-9dN+yqs/StFA6GU5y/qVgVrGJ3P7K/08GiNeFTPO1g4="
+    "version": "2.5.3",
+    "hash": "sha256-Y/mxk+35HFFCOAXqhEcUD0pS5vIMWPc1ncy8VwtkNWI="
   },
   {
     "pname": "Microsoft.Testing.Extensions.TrxReport.Abstractions",
-    "version": "2.5.1",
-    "hash": "sha256-RSOwqSdDpTOZzb1UpG3XtEH7gC5RSzIxO3eNsMHQdLs="
+    "version": "2.5.3",
+    "hash": "sha256-3CFwlo6L+s7S7SPmrX+9Xr2Igq+vaYo5xVSPztNLkoo="
   },
   {
     "pname": "Microsoft.Testing.Platform",
@@ -461,23 +481,23 @@
   },
   {
     "pname": "Microsoft.Testing.Platform",
-    "version": "2.5.1",
-    "hash": "sha256-fTUJLHC4ZZkxSt8Fv0pwYdoD/AjI5JPwKdpr1Npu82k="
+    "version": "2.5.3",
+    "hash": "sha256-vvPP/WbbB0szNkju8xrbigVr9/IvlaG5JOdkJBMf2kI="
   },
   {
     "pname": "Microsoft.Testing.Platform.MSBuild",
-    "version": "2.5.1",
-    "hash": "sha256-M1E2gk5/m8i8d/ZwDd9TaiZPKyejB8MhQ737rBKpj2k="
+    "version": "2.5.3",
+    "hash": "sha256-clELU2sqBqavkYXMp6+gMHfAuOFmXprdcJwL8bYwOck="
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "18.10.1",
-    "hash": "sha256-rtEsNPmOjjL1VCi6CRCLROMsbIia6sv6rGYciKUkbW8="
+    "version": "18.10.2",
+    "hash": "sha256-8Q/X5Qs8O64Tiy10JWtmiVMUjKI/pj3NW3Tl3DQF4ZY="
   },
   {
     "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "18.10.1",
-    "hash": "sha256-1lLjkHDqSCMGjopGg0KwaNnztQrh/aP7V7E+ydtkgiw="
+    "version": "18.10.2",
+    "hash": "sha256-X/v+Rim2y4w0M5WY2YNYTsi24TwJR9tI5rIKS4xWtuw="
   },
   {
     "pname": "Mono.Cecil",
@@ -486,23 +506,23 @@
   },
   {
     "pname": "MSTest",
-    "version": "4.5.1",
-    "hash": "sha256-mSh4JiJL8GK67IvKKGh6tBfigXKqt+o6T0UTipFET9c="
+    "version": "4.5.3",
+    "hash": "sha256-Acb3hUJc0+1W09KaTTCLbEHxwjp9wlvJU5OiCQ6+re0="
   },
   {
     "pname": "MSTest.Analyzers",
-    "version": "4.5.1",
-    "hash": "sha256-cVEojeCv7lTed4nE8kbbiOc3KsB/eOemu/qcHUPX9iY="
+    "version": "4.5.3",
+    "hash": "sha256-lq4MF4bMQgHgEbtbyMGiVFC2svrWulcozgY38zrro4Q="
   },
   {
     "pname": "MSTest.TestAdapter",
-    "version": "4.5.1",
-    "hash": "sha256-6hTrGg/iiXUU+DvIm929NF4Y8voGnVp7Bbr2J1fO3Ak="
+    "version": "4.5.3",
+    "hash": "sha256-lTRcMoOywjquNiFQFb8OWqxiixWyKtEXCIeCmSu0Dgw="
   },
   {
     "pname": "MSTest.TestFramework",
-    "version": "4.5.1",
-    "hash": "sha256-tMPSCbG5nXljZ0OhBTz9Cjx6G7+eG537/91RdhADWiY="
+    "version": "4.5.3",
+    "hash": "sha256-buQ9o0egy+/DmlPOhcFrbi6P1MbZR3AgVo5t/PtQKyA="
   },
   {
     "pname": "Net.Codecrete.QrCodeGenerator",
@@ -536,118 +556,128 @@
   },
   {
     "pname": "NLog.Extensions.Logging",
-    "version": "6.2.2",
-    "hash": "sha256-AZMbA+Q6V6zaeOpi1Fie8jzry2Lb45dQ1tDnQFdgOIo="
+    "version": "6.3.0",
+    "hash": "sha256-4VGjprnKho7nDFCgz1XPvor2whGDhWFIqMxouy1xw8A="
   },
   {
     "pname": "NLog.Web.AspNetCore",
-    "version": "6.2.2",
-    "hash": "sha256-dm4WT3xDrG26elp7odj5gYlng6tWxy0/YWgR86gISfs="
+    "version": "6.3.0",
+    "hash": "sha256-CGLe+J34YmTcKrIfVstoHkzwvVq97TEgPYKeaXOEaqQ="
   },
   {
     "pname": "OpenTelemetry",
-    "version": "1.20.1",
-    "hash": "sha256-rSeox6iCM5xnXMHIm2i+58G/oAkuJqBZY+utl7PBSgQ="
+    "version": "1.21.0",
+    "hash": "sha256-TZ9NKrAwTcPLxD3TOF6lKk7qt2MbGnsBXpV+kILsUPs="
   },
   {
     "pname": "OpenTelemetry.Api",
-    "version": "1.20.1",
-    "hash": "sha256-C7UpZLEjwr3ZQxFckcqaK+AQJGTWlh8BQSFsjG/cou4="
+    "version": "1.21.0",
+    "hash": "sha256-YUmcMN6v16RWbcHsAzY3/yCuTh0ad5PbsHvzV1f2ysE="
   },
   {
     "pname": "OpenTelemetry.Api.ProviderBuilderExtensions",
-    "version": "1.20.1",
-    "hash": "sha256-zNY3YsRojI5o7EWaTcVbJLBWTgkEslTpUN+ZKCcT+qU="
+    "version": "1.21.0",
+    "hash": "sha256-hqHsKZxxVUNHT1e1vfqQjHEMG76izJbEGLosOxIMSAE="
   },
   {
     "pname": "OpenTelemetry.Exporter.Prometheus.AspNetCore",
-    "version": "1.20.1-beta.1",
-    "hash": "sha256-J4+OLuzUdzL3ltaAynF/BjpJjWOpQ7P6/cxTVi1S/kQ="
+    "version": "1.21.0-beta.1",
+    "hash": "sha256-nwqX7LJFyvCRdW37HOvYMUIMxEOchKeAq5jmrkeUB3Q="
   },
   {
     "pname": "OpenTelemetry.Extensions.Hosting",
-    "version": "1.20.1",
-    "hash": "sha256-y2VsIRMPNT2Cp7IRiQ3Xwp1BxIrFEgBuZu53uia5qhY="
+    "version": "1.21.0",
+    "hash": "sha256-8kWNlS8Firprzsq6GjsS/rQsdBPguomfNPy6Q5dGmOA="
   },
   {
     "pname": "OpenTelemetry.Instrumentation.AspNetCore",
-    "version": "1.20.1",
-    "hash": "sha256-d1W4yi38d8YqspFBc3LoxSME5IsQ/6aTu8GWERMNbng="
+    "version": "1.21.0",
+    "hash": "sha256-/GFymHr+OCzMRBMnPR8ihGb7hjSxXTvSSCaoMZH1oxw="
   },
   {
     "pname": "OpenTelemetry.Instrumentation.Http",
-    "version": "1.20.1",
-    "hash": "sha256-NRHdTtcZhRouITjPKOYC8z+HMl1luMPxlU0b1xxAGHg="
+    "version": "1.21.0",
+    "hash": "sha256-1x+pvJQ8l0oICbEzEzw3tUtSLkaxkg11Tcr+gDUYHZo="
+  },
+  {
+    "pname": "OpenTelemetry.Instrumentation.Process",
+    "version": "1.21.0-rc.1",
+    "hash": "sha256-ey2PL6fBe6XnKGpdDIzbxIvwN4rhJzebY9vT2Oiubcw="
   },
   {
     "pname": "OpenTelemetry.Instrumentation.Runtime",
-    "version": "1.20.1",
-    "hash": "sha256-y+IalvakDtfyAaLc2L1x7ogwQubyz0dG7DjxmqsU0VY="
+    "version": "1.21.0",
+    "hash": "sha256-n1lj1fs7uf/ItOo/0V+Liy41FF+zNMCHfDy3KTHhncc="
   },
   {
     "pname": "protobuf-net",
-    "version": "3.4.30",
-    "hash": "sha256-hxDFzxObqjar5RENSbkLsNFX2xTe3LN8tr7fSWzy1+c="
+    "version": "3.4.40",
+    "hash": "sha256-gZRb07AE19HLTmgcKVda0Eg/+rxoOYGCfECktcRzqbM="
   },
   {
     "pname": "protobuf-net.Core",
-    "version": "3.4.30",
-    "hash": "sha256-/D/6S3rdbwBdisgo4f4PHNdlzP29bKoow/sPiEg9Jfk="
+    "version": "3.4.40",
+    "hash": "sha256-MQ9priCqHoJUcf0gXJ/C9KBkE0ocXsWoZnXPpsRHf98="
   },
   {
     "pname": "Scalar.AspNetCore",
-    "version": "2.18.3",
-    "hash": "sha256-V7Ja2yX6rtV4kDG6XpQBc1OIebQBJAjQFL3d1bFfQDw="
+    "version": "3.3.0",
+    "hash": "sha256-ta+dJI+VpyQCdWbNVekRdD0uCUsxYtjin+Kvlvjlpdk="
   },
   {
     "pname": "SteamKit2",
-    "version": "3.5.0",
-    "hash": "sha256-aIJvc26TKZFCzQ449uTmC8kRSKb6ZemoNZqBlS3auH8="
+    "version": "4.0.0-beta.2",
+    "hash": "sha256-63M8IwZwmD5LwTAzTBV04QreyzsNJ6VJ3vnT0HqISE4="
   },
   {
     "pname": "System.Composition",
-    "version": "10.0.14",
-    "hash": "sha256-N4JZwvz7m+unY2qemfddO58Xp0q9j0G/k3nl8JNio54="
+    "version": "11.0.0",
+    "hash": "sha256-SDDeFNcE1kpY5asNVaDuf4A7P7MJh+gBjry4zXm9SdA="
   },
   {
     "pname": "System.Composition.AttributedModel",
-    "version": "10.0.14",
-    "hash": "sha256-LGZkKxNd8DturhR9Fq0I2hM4MrkWzGbRQ1e1IEIp3lA="
+    "version": "11.0.0",
+    "hash": "sha256-FfUWIPD01d5UPRF/uNV5Q0lBAllMpxZ5pzbzjrgr3bY="
   },
   {
     "pname": "System.Composition.Convention",
-    "version": "10.0.14",
-    "hash": "sha256-znzjQiWdeKBgWpYAWF1jNVTKBnVRADw6R1mb1cIUsSA="
+    "version": "11.0.0",
+    "hash": "sha256-pM/HPWOuR6U/UsGX8IRmlUxMzMqAtYDpOqh/rGu5tXc="
   },
   {
     "pname": "System.Composition.Hosting",
-    "version": "10.0.14",
-    "hash": "sha256-5FRDWU6KbIuQPjBX3fq5/h9JI8bgl9jofGobj5VZfvI="
+    "version": "11.0.0",
+    "hash": "sha256-56zz6b8IF/FVhr8gn5jTHGFjg/0NwpIcDDKqMs5Hv2k="
   },
   {
     "pname": "System.Composition.Runtime",
-    "version": "10.0.14",
-    "hash": "sha256-KyHgijo/zOnI18OFk5AJv3uXMU0Uj9kCoTzYVuZeasA="
+    "version": "11.0.0",
+    "hash": "sha256-eVDkEO80DyG8V53FpeLcUAIrhdMbUe6wQjatadHJM7Q="
   },
   {
     "pname": "System.Composition.TypedParts",
-    "version": "10.0.14",
-    "hash": "sha256-rlE75yeXq1/MeoujfGc1uri3VilrVXKy9r9a3z+lZj4="
+    "version": "11.0.0",
+    "hash": "sha256-BIztveVZl3qFLu/D4XEHvyJj5RLLzANH6PgtUbG27BM="
+  },
+  {
+    "pname": "System.Diagnostics.EventLog",
+    "version": "11.0.0",
+    "hash": "sha256-Y89vBy8wkDqH9J1d5oQDNlcU6+YXPQOAI7LNbXVgU3Q="
   },
   {
     "pname": "System.IO.Hashing",
-    "version": "10.0.12",
-    "hash": "sha256-2RjeBEFopI4UinPoTG22+P6lcJY4SNxMA2MarZeVjdE="
+    "version": "10.0.13",
+    "hash": "sha256-UudWV2IQhjERtHAWD7oUcu4q2b1pOPzAOcsH7xdYszQ="
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "10.0.14",
-    "hash": "sha256-atoYZG7zRdPkPiXqUpc9XLqYz5ED3xTfChj+toX6fzU="
+    "version": "11.0.0",
+    "hash": "sha256-JkXREGxiyfsBR+i57HRyaJqnqATF5lYNlX2s8x9bs34="
   },
   {
     "pname": "Tmds.DBus.Protocol",
-    "version": "0.95.1",
-    "hash": "sha256-LUum1jB4RxzgfoqwxKoTRe7UdhTikbBh5Em7g4gvp3U="
+    "version": "0.95.2",
+    "hash": "sha256-6aDaOhzL6sIUzJGgzyg4Pu/hLR3AzHnVyPUIZdYqYTU="
   },
   {
     "pname": "ZstdSharp.Port",
diff --git a/pkgs/by-name/ar/archisteamfarm/package.nix b/pkgs/by-name/ar/archisteamfarm/package.nix
index e2035bca2a55..4d0cc17ed1ba 100644
--- a/pkgs/by-name/ar/archisteamfarm/package.nix
+++ b/pkgs/by-name/ar/archisteamfarm/package.nix
@@ -21,17 +21,17 @@ in
 buildDotnetModule rec {
   pname = "archisteamfarm";
   # nixpkgs-update: no auto update
-  version = "6.3.11.7";
+  version = "7.0.0.11";
 
   src = fetchFromGitHub {
     owner = "JustArchiNET";
     repo = "ArchiSteamFarm";
     tag = version;
-    hash = "sha256-ji/+urYyLLytYnk/eJefZW0Dnk+fvMKKXFOl23j/zyY=";
+    hash = "sha256-h8ovTyLB0qBQYcGZxAjJqFdRRGHHFUklqgWZIfRrBhc=";
   };
 
-  dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
-  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.aspnetcore_11_0;
+  dotnet-sdk = dotnetCorePackages.sdk_11_0;
 
   nugetDeps = ./deps.json;
 
@@ -53,7 +53,7 @@ buildDotnetModule rec {
     "-p:RuntimeIdentifiers="
   ];
   dotnetBuildFlags = [
-    "--framework=net10.0"
+    "--framework=net11.0"
   ];
   dotnetInstallFlags = dotnetBuildFlags;
 
diff --git a/pkgs/by-name/ar/archisteamfarm/web-ui/default.nix b/pkgs/by-name/ar/archisteamfarm/web-ui/default.nix
index 08872fcf45c0..367dedda26bb 100644
--- a/pkgs/by-name/ar/archisteamfarm/web-ui/default.nix
+++ b/pkgs/by-name/ar/archisteamfarm/web-ui/default.nix
@@ -7,7 +7,7 @@
 
 buildNpmPackage rec {
   pname = "asf-ui";
-  version = "66cde9c899248f2c2f2b4e8d402646a8642cb345";
+  version = "cc6521a3ac49ec35398824c56d10c69f3c5758b1";
 
   src = fetchFromGitHub {
     owner = "JustArchiNET";
@@ -15,10 +15,10 @@ buildNpmPackage rec {
     # updated by the update script
     # this is always the commit that should be used with asf-ui from the latest asf version
     rev = version;
-    hash = "sha256-rkfWL41Ib4ADfYYWQMsNSDYpHUwLTPdixDIdEWqvs0Q=";
+    hash = "sha256-0eeMXchugo6BVr+kBX6Qe5FCk3AV0J9yAlW9uKJU5wI=";
   };
 
-  npmDepsHash = "sha256-y9lOp1TsMv9eewaMzP2SZOKGJsbazzoJWVbV/eS3P4c=";
+  npmDepsHash = "sha256-/GS8w5oyVocJmORqItHIznl7PWx6wlpnd5NVhVBYYbo=";
 
   installPhase = ''
     runHook preInstall
