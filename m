From: "ncaq" <ncaq@ncaq.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsautocomplete: 0.83.0 -> 0.86.1
Date: Fri, 06 Nov 2026 12:41:51 +0000
Message-ID: <583998.patch.4d8b18dce3b8@nixpkgs.nixlore.dev>
In-Reply-To: <583998@nixpkgs.nixlore.dev>
References: <583998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583998/commits/4d8b18dce3b85987e196d3a28033de5be4ea100f
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ionide/FsAutoComplete/compare/v0.83.0...v0.86.1

Changelog: https://github.com/ionide/FsAutoComplete/releases/tag/v0.86.1

Since 0.86.0 upstream targets `net10.0` only and requires the .NET 10 SDK,
because FSharp.Analyzers.SDK 0.38+ targets .NET 10 and analyzers are hosted in-process.
Switch `dotnet-sdk` and `dotnet-runtime` to `dotnetCorePackages.sdk_10_0` accordingly.
This also moves the package off .NET 8,
whose support ends on 2026-11-11.

The project file now declares a single `TargetFramework`,
so the `substituteInPlace` that collapsed `TargetFrameworks` is no longer needed and is removed.

Assisted-by: Claude Code (claude-fable-5-1)
---
 pkgs/by-name/fs/fsautocomplete/deps.json   | 232 +++++++++++++--------
 pkgs/by-name/fs/fsautocomplete/package.nix |  11 +-
 2 files changed, 145 insertions(+), 98 deletions(-)

diff --git a/pkgs/by-name/fs/fsautocomplete/deps.json b/pkgs/by-name/fs/fsautocomplete/deps.json
index 903bf37b6d83..ef35234d3d06 100644
--- a/pkgs/by-name/fs/fsautocomplete/deps.json
+++ b/pkgs/by-name/fs/fsautocomplete/deps.json
@@ -36,13 +36,13 @@
   },
   {
     "pname": "DiffPlex",
-    "version": "1.7.2",
-    "hash": "sha256-Vsn81duAmPIPkR40h5bEz7hgtF5Kt5nAAGhQZrQbqxE="
+    "version": "1.9.0",
+    "hash": "sha256-ozj2ME8fTj3AXMUguIqI45ecLS41WnOETCxCG6bDeo4="
   },
   {
     "pname": "dotnet-reportgenerator-globaltool",
-    "version": "5.3.8",
-    "hash": "sha256-jJQ6aB7ePEPVKKeGowBM4b1PNRSvDhREBJFFlap2CHU="
+    "version": "5.5.11",
+    "hash": "sha256-MjIaSO34kxCbf52BqpGvGxk3DsSrDhGsUpRBha2P1d4="
   },
   {
     "pname": "DotNet.ReproducibleBuilds",
@@ -51,23 +51,23 @@
   },
   {
     "pname": "Expecto",
-    "version": "10.2.3",
-    "hash": "sha256-klv7QbGwd0ClMSe+wJ38URVmIawV2ksyrjzQbGhVUPg="
+    "version": "11.1.1",
+    "hash": "sha256-h9zUxO8LUgm7druVcCkcL3AB1KoQfHKk2NjoJxq5+2k="
   },
   {
     "pname": "Expecto.Diff",
-    "version": "10.2.1",
-    "hash": "sha256-qLDLd8xZia6eDCt3PmZbnF6BtBBAHHYwe2CCPqTvSnY="
+    "version": "11.1.1",
+    "hash": "sha256-/Pb8z14GzVrVHJ3VKcBWJrlA2gLg1rX6hu3U3WfPhnY="
   },
   {
     "pname": "fantomas",
-    "version": "7.0.3",
-    "hash": "sha256-0XlfV7SxXPDnk/CjkUesJSaH0cxlNHJ+Jj86zNUhkNA="
+    "version": "8.0.10",
+    "hash": "sha256-6COALDMVWBydAcmWj1tYP7e50VnP3nIuZ5xL4gZk8bI="
   },
   {
     "pname": "Fantomas.Client",
-    "version": "0.9.1",
-    "hash": "sha256-KIHugHvwgaCVD/XQ0FjeZKhiSzzHJyovVPtM5IzttJI="
+    "version": "0.12.0-beta-004",
+    "hash": "sha256-sDw4YSjYxjLnHQ6GonSkTHdEXYk8V5ztqxrLtSLiwOA="
   },
   {
     "pname": "FParsec",
@@ -76,23 +76,28 @@
   },
   {
     "pname": "fsharp-analyzers",
-    "version": "0.35.0",
-    "hash": "sha256-GxQR3Fq28cb+akNbzRTav9nhMtayN/0g2d1G6Ml+ck4="
+    "version": "0.41.0",
+    "hash": "sha256-hrgX96vZrS4+D8z3naVo0jFlipRhVyxI8R674gar0Ho="
   },
   {
     "pname": "FSharp.Analyzers.Build",
-    "version": "0.3.0",
-    "hash": "sha256-Lrb30y+i2NuSyFT/kBQz0HKKGDAi1dGso4T7TROTMbE="
+    "version": "0.5.0",
+    "hash": "sha256-nkSCqy0kVUDCTvrPQzpu8dNek7sg8DeuNg0L5M06y64="
   },
   {
     "pname": "FSharp.Analyzers.SDK",
-    "version": "0.35.0",
-    "hash": "sha256-JlwkutVgOUDZJ7PfzgXn6Pepr30Qd7M9FpcZwVXNGhc="
+    "version": "0.41.0",
+    "hash": "sha256-iI2kgjxmj4pEvDfZVcar+1iCEib9JvhV6pXg5CmUjfc="
+  },
+  {
+    "pname": "FSharp.Compiler.Service",
+    "version": "43.12.201",
+    "hash": "sha256-lYlDHWSRUqkyUwzdSJnFlB6dfrclDlPo7n8dJiGQvC4="
   },
   {
     "pname": "FSharp.Compiler.Service",
-    "version": "43.10.101",
-    "hash": "sha256-5r9ulr3IVW74Z/RRZ24RhI6wSPdv4jUZHNBKRhRIWco="
+    "version": "43.12.402",
+    "hash": "sha256-3I7YoYYNqXahAs/cQLFSsGNVxLvGe53fAuoHdOsfAJ0="
   },
   {
     "pname": "FSharp.Control.AsyncSeq",
@@ -106,8 +111,8 @@
   },
   {
     "pname": "FSharp.Core",
-    "version": "10.0.101",
-    "hash": "sha256-i7crdE0/u+/mFCD1rNFc/iT5TFr8Dae9dNpVRmbpSbY="
+    "version": "10.1.402",
+    "hash": "sha256-2vDEOE7f5A9ofoVmKK1Sy1xV5aM4nYAZDcBEnHWLnfc="
   },
   {
     "pname": "FSharp.Data.Adaptive",
@@ -201,13 +206,13 @@
   },
   {
     "pname": "ICSharpCode.Decompiler",
-    "version": "8.2.0.7535",
-    "hash": "sha256-4BWs04Va9pc/SLeMA/vKoBydhw+Bu6s9MDtoo/Ucft8="
+    "version": "11.1.0.9782",
+    "hash": "sha256-H3bfTTUZO6TutQ/82E6uOBosSMZ/lcEQTcQGdZRIqBE="
   },
   {
     "pname": "Ionide.Analyzers",
-    "version": "0.14.11",
-    "hash": "sha256-aF2cKl5FcRNu0uV5WBq4IzzrJZfAfMb0jD8G3kMKAX8="
+    "version": "0.20.0",
+    "hash": "sha256-kRgjNy0gjfCiR9/8kaujGeNmngofGIbp5VNb2l3BKdU="
   },
   {
     "pname": "Ionide.KeepAChangelog.Tasks",
@@ -221,18 +226,18 @@
   },
   {
     "pname": "Ionide.ProjInfo",
-    "version": "0.74.1",
-    "hash": "sha256-haxYYj6EboU7NLrlXSw/wTyMLnnXcw45FDyWkYx71f4="
+    "version": "0.75.3",
+    "hash": "sha256-W45D6dzdSt86/gX1AaFoQb75DL34if6Zd9+S6sf2PRM="
   },
   {
     "pname": "Ionide.ProjInfo.FCS",
-    "version": "0.74.1",
-    "hash": "sha256-dQD9wRI98kV8KfV0Tl0gM+dsYHHa5gm0Vvn2Yy8jz1Y="
+    "version": "0.75.3",
+    "hash": "sha256-EKy4GmuioGO1tQIxlSNFBqaomCKo9zm5nJRFCWfczJE="
   },
   {
     "pname": "Ionide.ProjInfo.ProjectSystem",
-    "version": "0.74.1",
-    "hash": "sha256-rwxY8UCvH7qPurMafpTskWqVCoauZ5Pdmhq2pyI1nuE="
+    "version": "0.75.3",
+    "hash": "sha256-/n9NpYxvY168VPydCQVOP54bueXHfuLIozjs49LOdUI="
   },
   {
     "pname": "LinkDotNet.StringBuilder",
@@ -246,18 +251,23 @@
   },
   {
     "pname": "MessagePack",
-    "version": "2.5.192",
-    "hash": "sha256-M9QUEAIeSoSgO3whVkOou0F8kbKCNJ7HHAvTZgytkPU="
+    "version": "2.5.302",
+    "hash": "sha256-Dx/ofFClAvm+7NhI4k1OjNMIYAksRJcnFtmP0wPrgZ0="
   },
   {
     "pname": "MessagePack.Annotations",
-    "version": "2.5.192",
-    "hash": "sha256-DLtncnaQ9Sp5YmWm89+2w3InhdU1ZQxnJgbonAq/1aM="
+    "version": "2.5.302",
+    "hash": "sha256-4RIgRR1NctocYHAqzVqjEG/Xw/qNev/d4erkUNQHVbI="
+  },
+  {
+    "pname": "Microsoft.ApplicationInsights",
+    "version": "2.23.0",
+    "hash": "sha256-5sf3bg7CZZjHseK+F3foOchEhmVeioePxMZVvS6Rjb0="
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "9.0.1",
-    "hash": "sha256-A3W2Hvhlf1ODx1NYWHwUyziZOGMaDPvXHZ/ubgNLYJA="
+    "version": "10.0.11",
+    "hash": "sha256-6+uy6Zu0BHFuj7ay6HOJBbHDm6k/tMAQrSrJTDf0Cus="
   },
   {
     "pname": "Microsoft.Bcl.Cryptography",
@@ -304,6 +314,11 @@
     "version": "3.11.0",
     "hash": "sha256-hQ2l6E6PO4m7i+ZsfFlEx+93UsLPo4IY3wDkNG11/Sw="
   },
+  {
+    "pname": "Microsoft.CodeAnalysis.Analyzers",
+    "version": "3.3.4",
+    "hash": "sha256-qDzTfZBSCvAUu9gzq2k+LOvh6/eRvJ9++VCNck/ZpnE="
+  },
   {
     "pname": "Microsoft.CodeAnalysis.Common",
     "version": "4.11.0",
@@ -391,8 +406,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "9.0.1",
-    "hash": "sha256-2tWVTPHsw1NG2zO0zsxvi1GybryqeE1V00ZRE66YZB4="
+    "version": "10.0.11",
+    "hash": "sha256-5PZeQgWmVo8K+7GgKEVAd6xcn+3XVNVzT4cg/DBtjqY="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
@@ -406,8 +421,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "9.0.1",
-    "hash": "sha256-aFZeUno9yLLbvtrj53gA7oD41vxZZYkrJhlOghpMEjo="
+    "version": "10.0.11",
+    "hash": "sha256-HdUH2q55lbAwMswMdQjX01DrgaxegtbyMo4VYezhB1o="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Configuration",
@@ -441,8 +456,8 @@
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
-    "version": "5.0.0",
-    "hash": "sha256-LIcg1StDcQLPOABp4JRXIs837d7z0ia6+++3SF3jl1c="
+    "version": "1.1.0",
+    "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
@@ -454,10 +469,35 @@
     "version": "5.0.0",
     "hash": "sha256-5rFBJ8Fkw7+11iCG9nMVhOqPCpyVIrbUzrFQhc/2eHw="
   },
+  {
+    "pname": "Microsoft.Testing.Extensions.Telemetry",
+    "version": "2.3.3",
+    "hash": "sha256-Doo1IAwnDlbqyg2Q6p82RuYYAQ7VkJnY4Pn9MDZqCOs="
+  },
+  {
+    "pname": "Microsoft.Testing.Extensions.TrxReport.Abstractions",
+    "version": "2.3.3",
+    "hash": "sha256-YAgHS3B0LwRvIHer285QuSrYCO5FcSpAXazL5pNHB4Y="
+  },
+  {
+    "pname": "Microsoft.Testing.Extensions.VSTestBridge",
+    "version": "2.3.3",
+    "hash": "sha256-/UlwUEIwQyNZxdD0jNcV34ZJ20aLe2kWQTvH3LOIHes="
+  },
+  {
+    "pname": "Microsoft.Testing.Platform",
+    "version": "2.3.3",
+    "hash": "sha256-sH0AyrX0ny0JgVkgRLrvPXIKB55pQWAcd5AERYSzF0o="
+  },
+  {
+    "pname": "Microsoft.Testing.Platform.MSBuild",
+    "version": "2.3.3",
+    "hash": "sha256-JeU3+8OebODA2k6KSorm2P7piuQZRdS1hhJKAwdfSJA="
+  },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "17.12.0",
-    "hash": "sha256-3XBHBSuCxggAIlHXmKNQNlPqMqwFlM952Av6RrLw1/w="
+    "version": "18.4.0",
+    "hash": "sha256-ERL2goDaM0vUElW25DM/5lI2WplE5E6g9mhTegY0bC8="
   },
   {
     "pname": "Microsoft.TestPlatform.TestHost",
@@ -475,19 +515,14 @@
     "hash": "sha256-7BmeidGDb19wfvpaYA91luCFE1CStb8iLlnyJhVCJ6w="
   },
   {
-    "pname": "Microsoft.VisualStudio.Threading",
-    "version": "17.12.19",
-    "hash": "sha256-4lriaeIL8wbirIvT1sxLTsL8dny+0Puq+OFxrp/4nng="
-  },
-  {
-    "pname": "Microsoft.VisualStudio.Threading.Analyzers",
-    "version": "17.12.19",
-    "hash": "sha256-7EteBGfUDOOpDihazJ4XGuPA2dvdc7HkpV8zTVl3FdQ="
+    "pname": "Microsoft.VisualStudio.Threading.Only",
+    "version": "17.14.15",
+    "hash": "sha256-o15PJKoIqyfgP2jqybgkydc8bKVZUpCCcrPR05rO7k4="
   },
   {
     "pname": "Microsoft.VisualStudio.Validation",
-    "version": "17.8.8",
-    "hash": "sha256-sB8GLRiJHX3Py7qeBUnUANiDWhyPtISon6HQs+8wKms="
+    "version": "17.13.22",
+    "hash": "sha256-ArINoBy7Q8bTCVPM9/y8MH0pe8TkhaYrH9PjrZijnY0="
   },
   {
     "pname": "Microsoft.Win32.Registry",
@@ -499,10 +534,15 @@
     "version": "0.11.6",
     "hash": "sha256-0qI4MqqpSLqaAazEK1cm40xfmVlY8bMNRcDnxws6ctU="
   },
+  {
+    "pname": "Nerdbank.MessagePack",
+    "version": "1.2.30",
+    "hash": "sha256-+84qM+0xtnc8UxKnOxNN8t4hjFtQCd7TMyxlbdgF6ZU="
+  },
   {
     "pname": "Nerdbank.Streams",
-    "version": "2.11.79",
-    "hash": "sha256-1bzibVcSH8LJMR8Nb6Q0q/7fieTgxRnVY4C1RvRbrrI="
+    "version": "2.13.16",
+    "hash": "sha256-VdiB31IDleh/hDFtxAtL2N0WAHo8PgyyyX3Q6/un93A="
   },
   {
     "pname": "NETStandard.Library",
@@ -516,8 +556,8 @@
   },
   {
     "pname": "Newtonsoft.Json",
-    "version": "13.0.3",
-    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
+    "version": "13.0.4",
+    "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
   },
   {
     "pname": "NuGet.Frameworks",
@@ -551,8 +591,8 @@
   },
   {
     "pname": "Paket",
-    "version": "10.0.0-alpha011",
-    "hash": "sha256-0IIN6RMReCb7azSmurOnGgCF0HtPT0lYnxFDZsqor/g="
+    "version": "12.0.0-alpha002",
+    "hash": "sha256-rtuGGdRN0AaGvCPJYlOIXmmE0tZX3iNWpc8sOMz7abs="
   },
   {
     "pname": "Perfolizer",
@@ -564,6 +604,11 @@
     "version": "0.3.1",
     "hash": "sha256-RpLtDGUggvo7cSKOgzJ6WzU+KBueGPkRorvLMnRxFu0="
   },
+  {
+    "pname": "PolyType",
+    "version": "1.3.1",
+    "hash": "sha256-J/7MGrY/O0MW429HtRFHPbOD21XLa0c1XSg+wJFky4w="
+  },
   {
     "pname": "runtime.debian.8-x64.runtime.native.System.Security.Cryptography.OpenSsl",
     "version": "4.3.3",
@@ -666,8 +711,8 @@
   },
   {
     "pname": "SemanticVersioning",
-    "version": "2.0.2",
-    "hash": "sha256-d5tUJshDHk/rhNqt7Rl9S/Fg526el1faeanNHKcqtAg="
+    "version": "3.0.0",
+    "hash": "sha256-QBUqZMXNitshdBoVQoa3aRtMsYvPCL6nGLK0fSiJ5bY="
   },
   {
     "pname": "Serilog",
@@ -696,13 +741,13 @@
   },
   {
     "pname": "StreamJsonRpc",
-    "version": "2.20.20",
-    "hash": "sha256-t0DVjJejQBPk+LukHVuXSe0M2QWpDJt7W7q4DRR4OI4="
+    "version": "2.25.29",
+    "hash": "sha256-0Pe+axtiPfY4o1Nx6yl6oPffGP9QVV/JRIVz56XBERs="
   },
   {
     "pname": "System.Buffers",
-    "version": "4.6.0",
-    "hash": "sha256-c2QlgFB16IlfBms5YLsTCFQ/QeKoS6ph1a9mdRkq/Jc="
+    "version": "4.6.1",
+    "hash": "sha256-sARR6R0Bb77Aka0eNh86cBXh2R1AR/fkinRFWypnPXk="
   },
   {
     "pname": "System.CodeDom",
@@ -721,8 +766,8 @@
   },
   {
     "pname": "System.Collections.Immutable",
-    "version": "9.0.1",
-    "hash": "sha256-23od93P7QHRzlL5NtKNUDujiYGeXRkkw7lXkyN4zOGY="
+    "version": "10.0.12",
+    "hash": "sha256-KXBM7kkTgUSrIA21lySbIWQBeuEYqJF8DvWMlBaGMwM="
   },
   {
     "pname": "System.CommandLine",
@@ -734,6 +779,11 @@
     "version": "5.0.0",
     "hash": "sha256-0pST1UHgpeE6xJrYf5R+U7AwIlH3rVC3SpguilI/MAg="
   },
+  {
+    "pname": "System.Composition",
+    "version": "8.0.0",
+    "hash": "sha256-rA118MFj6soKN++BvD3y9gXAJf0lZJAtGARuznG5+Xg="
+  },
   {
     "pname": "System.Composition",
     "version": "9.0.1",
@@ -764,6 +814,11 @@
     "version": "9.0.1",
     "hash": "sha256-fyLCfmGKgUSIpizl6OiSX61Td9xmLjii/PDQAowCihc="
   },
+  {
+    "pname": "System.Configuration.ConfigurationManager",
+    "version": "8.0.0",
+    "hash": "sha256-xhljqSkNQk8DMkEOBSYnn9lzCSEDDq4yO910itptqiE="
+  },
   {
     "pname": "System.Configuration.ConfigurationManager",
     "version": "9.0.1",
@@ -776,8 +831,8 @@
   },
   {
     "pname": "System.Diagnostics.DiagnosticSource",
-    "version": "9.0.1",
-    "hash": "sha256-nIIvVK+5uyOhAuU2sERNADK4N/A/x0MilBH/EAr1gOA="
+    "version": "10.0.12",
+    "hash": "sha256-J0qVWmmocw1ZLp9/wlAR1tKKtr6vNJetHrRGoopdGdw="
   },
   {
     "pname": "System.Diagnostics.EventLog",
@@ -846,8 +901,8 @@
   },
   {
     "pname": "System.Memory",
-    "version": "4.6.0",
-    "hash": "sha256-OhAEKzUM6eEaH99DcGaMz2pFLG/q/N4KVWqqiBYUOFo="
+    "version": "4.6.3",
+    "hash": "sha256-JgeK63WMmumF6L+FH5cwJgYdpqXrSDcgTQwtIgTHKVU="
   },
   {
     "pname": "System.Net.Http",
@@ -861,8 +916,8 @@
   },
   {
     "pname": "System.Numerics.Vectors",
-    "version": "4.6.0",
-    "hash": "sha256-fKS3uWQ2HmR69vNhDHqPLYNOt3qpjiWQOXZDHvRE1HU="
+    "version": "4.6.1",
+    "hash": "sha256-K8UAqG3LAvIDLW2Hf54tbp5KeQgOVyObQZhnnUAx8sc="
   },
   {
     "pname": "System.Reactive",
@@ -891,8 +946,8 @@
   },
   {
     "pname": "System.Reflection.Metadata",
-    "version": "9.0.1",
-    "hash": "sha256-7YYxXbXteRDhIFNbJbJ3jcYWOTArHJmyA6KpUyxNmbw="
+    "version": "10.0.2",
+    "hash": "sha256-IJRpgEa6qzEMGe1+0DsHJVGHLTvaJAntF4EAt71hrug="
   },
   {
     "pname": "System.Reflection.MetadataLoadContext",
@@ -926,8 +981,8 @@
   },
   {
     "pname": "System.Runtime.CompilerServices.Unsafe",
-    "version": "6.1.0",
-    "hash": "sha256-NyqqpRcHumzSxpsgRDguD5SGwdUNHBbo0OOdzLTIzCU="
+    "version": "6.1.2",
+    "hash": "sha256-X2p/U680Zfkr622oc+vg5JYgbDEzE7mLre5DVaayWTc="
   },
   {
     "pname": "System.Runtime.Extensions",
@@ -949,11 +1004,6 @@
     "version": "4.3.0",
     "hash": "sha256-P5jHCgMbgFMYiONvzmaKFeOqcAIDPu/U8bOVrNPYKqc="
   },
-  {
-    "pname": "System.Security.AccessControl",
-    "version": "5.0.0",
-    "hash": "sha256-ueSG+Yn82evxyGBnE49N4D+ngODDXgornlBtQ3Omw54="
-  },
   {
     "pname": "System.Security.AccessControl",
     "version": "6.0.1",
@@ -1061,17 +1111,17 @@
   },
   {
     "pname": "System.Threading.Tasks.Extensions",
-    "version": "4.6.0",
-    "hash": "sha256-OwIB0dpcdnyfvTUUj6gQfKW2XF2pWsQhykwM1HNCHqY="
+    "version": "4.6.3",
+    "hash": "sha256-GrySx1F6Ah6tfnnQt/PHC+dbzg+sfP47OOFX0yJF/xo="
   },
   {
     "pname": "telplin",
-    "version": "0.9.6",
-    "hash": "sha256-kBiLPgmdKpCx+0x06E7Sq3xoDAFVjLrBPI5F4rU1j3I="
+    "version": "0.17.1",
+    "hash": "sha256-EgVyJZe1Wa8Ge+3AmfYw5CF0x4eBRh/7qoWbP0GguSI="
   },
   {
     "pname": "YoloDev.Expecto.TestSdk",
-    "version": "0.14.3",
-    "hash": "sha256-3FIZM+GYsBsFGhLsasF7Ia9nXHSpqooQNe5H7ANy334="
+    "version": "0.16.1",
+    "hash": "sha256-ldR4JFxgRaH9k+Lc3MvqTCfOLMnphC13DhsQm+0lJh4="
   }
 ]
diff --git a/pkgs/by-name/fs/fsautocomplete/package.nix b/pkgs/by-name/fs/fsautocomplete/package.nix
index a41c089a6a5a..627a5eb81162 100644
--- a/pkgs/by-name/fs/fsautocomplete/package.nix
+++ b/pkgs/by-name/fs/fsautocomplete/package.nix
@@ -9,26 +9,23 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "fsautocomplete";
-  version = "0.83.0";
+  version = "0.86.1";
 
   src = fetchFromGitHub {
     owner = "ionide";
     repo = "FsAutoComplete";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1WK6vb/UfqnF5KlwrjmGTPeAnEgwPswcYweeotB6j00=";
+    hash = "sha256-1dSNnrrzqBcOmzHIkX0GNFDloRwWgZWdcPDRij37QT4=";
   };
 
   nugetDeps = ./deps.json;
 
   postPatch = ''
     rm global.json
-
-    substituteInPlace src/FsAutoComplete/FsAutoComplete.fsproj \
-      --replace-fail TargetFrameworks TargetFramework
   '';
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.sdk_8_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.sdk_10_0;
 
   projectFile = "src/FsAutoComplete/FsAutoComplete.fsproj";
   executables = [ "fsautocomplete" ];
