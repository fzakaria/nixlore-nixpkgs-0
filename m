From: "rudesome" <26667983+rudesome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] azure-pipelines-agent: init at v4.272.0
Date: Fri, 18 Jul 2025 07:37:23 +0000
Message-ID: <426308.patch.25a901c9f63e@nixpkgs.nixlore.dev>
In-Reply-To: <426308@nixpkgs.nixlore.dev>
References: <426308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426308/commits/25a901c9f63e0dcc562eb20316bdd8285402edf5
X-GitHub-Login: rudesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../az/azure-pipelines-agent/deps.json        | 2058 +++++++++++++++++
 .../az/azure-pipelines-agent/package.nix      |  326 +++
 .../patches/dont-install-service.patch        |   23 +
 .../patches/env-sh-use-runner-root.patch      |   64 +
 .../patches/fix-license-dir.patch             |   13 +
 .../fix-logging-cs-create-folder.patch        |   13 +
 .../patches/host-context-dirs.patch           |   42 +
 .../patches/no-wrap-libicu.patch              |   13 +
 .../patches/use-get-directory-for-diag.patch  |   60 +
 .../az/azure-pipelines-agent/update.sh        |   18 +
 10 files changed, 2630 insertions(+)
 create mode 100644 pkgs/by-name/az/azure-pipelines-agent/deps.json
 create mode 100644 pkgs/by-name/az/azure-pipelines-agent/package.nix
 create mode 100644 pkgs/by-name/az/azure-pipelines-agent/patches/dont-install-service.patch
 create mode 100644 pkgs/by-name/az/azure-pipelines-agent/patches/env-sh-use-runner-root.patch
 create mode 100644 pkgs/by-name/az/azure-pipelines-agent/patches/fix-license-dir.patch
 create mode 100644 pkgs/by-name/az/azure-pipelines-agent/patches/fix-logging-cs-create-folder.patch
 create mode 100644 pkgs/by-name/az/azure-pipelines-agent/patches/host-context-dirs.patch
 create mode 100644 pkgs/by-name/az/azure-pipelines-agent/patches/no-wrap-libicu.patch
 create mode 100644 pkgs/by-name/az/azure-pipelines-agent/patches/use-get-directory-for-diag.patch
 create mode 100644 pkgs/by-name/az/azure-pipelines-agent/update.sh

diff --git a/pkgs/by-name/az/azure-pipelines-agent/deps.json b/pkgs/by-name/az/azure-pipelines-agent/deps.json
new file mode 100644
index 000000000000..c28d0bb32c8f
--- /dev/null
+++ b/pkgs/by-name/az/azure-pipelines-agent/deps.json
@@ -0,0 +1,2058 @@
+[
+  {
+    "pname": "Azure.Core",
+    "version": "1.40.0",
+    "hash": "sha256-c1DBQ+OmNAKoQkj3kC3U7yWy77yG+fo+H3vR1e+Qrpo="
+  },
+  {
+    "pname": "Azure.Core",
+    "version": "1.50.0",
+    "hash": "sha256-8Pjz0/2wTLK5uY7G5qrxQr4CsmrjiR8gL4g6zJymj5s="
+  },
+  {
+    "pname": "Azure.Identity",
+    "version": "1.12.0",
+    "hash": "sha256-F3dFL8/HHqYgINxe9OAkHW067KPcsKgLjcPTHmpfBAo="
+  },
+  {
+    "pname": "azuredevops-testresultparser",
+    "version": "1.0.2",
+    "hash": "sha256-Zz4ileinPaA6AT7WruT+9Np3Q1n9rO5XblXQlneQrFk=",
+    "url": "https://pkgs.dev.azure.com/mseng/c86767d8-af79-4303-a7e6-21da0ba435e2/_packaging/61a4ae2c-15fb-4085-b7f6-0044b9eb7b85/nuget/v3/flat2/azuredevops-testresultparser/1.0.2/azuredevops-testresultparser.1.0.2.nupkg"
+  },
+  {
+    "pname": "Castle.Core",
+    "version": "5.1.1",
+    "hash": "sha256-oVkQB+ON7S6Q27OhXrTLaxTL0kWB58HZaFFuiw4iTrE="
+  },
+  {
+    "pname": "CommandLineParser",
+    "version": "2.7.82",
+    "hash": "sha256-e37AhvNdSQ63ZyTuYeI8h9g81jLTiPgTAfW1i1Q4vmI="
+  },
+  {
+    "pname": "DotNet.Glob",
+    "version": "2.0.3",
+    "hash": "sha256-90PG75HGN3iClKO5XV8vtwvubXByM/FWCRP27eHWU68="
+  },
+  {
+    "pname": "Microsoft.ApplicationInsights",
+    "version": "2.22.0",
+    "hash": "sha256-mUQ63atpT00r49ca50uZu2YCiLg3yd6r3HzTryqcuEA="
+  },
+  {
+    "pname": "Microsoft.Artifacts.Authentication",
+    "version": "0.2.2",
+    "hash": "sha256-yJTdg+XV9vq3EKiNYjQM3jt4I7LjSdshO+B9xOxw5ww=",
+    "url": "https://pkgs.dev.azure.com/mseng/c86767d8-af79-4303-a7e6-21da0ba435e2/_packaging/61a4ae2c-15fb-4085-b7f6-0044b9eb7b85/nuget/v3/flat2/microsoft.artifacts.authentication/0.2.2/microsoft.artifacts.authentication.0.2.2.nupkg"
+  },
+  {
+    "pname": "Microsoft.AspNet.WebApi.Client",
+    "version": "5.2.7",
+    "hash": "sha256-Ie5qxPQhmMf9aUQxP+TSgLDWcj9OjGvAXL1I5mtbHMg="
+  },
+  {
+    "pname": "Microsoft.Azure.KeyVault.Core",
+    "version": "2.0.4",
+    "hash": "sha256-FgLjFDgF3MHJMoxqN5YkWabeGUtKWNKwr2X2n1D6Z2c="
+  },
+  {
+    "pname": "Microsoft.Azure.Storage.Blob",
+    "version": "11.2.3",
+    "hash": "sha256-6kPziUJoW0iKKCH8jX4A7msDZUE1xNjGtDRCk0D3A80="
+  },
+  {
+    "pname": "Microsoft.Azure.Storage.Common",
+    "version": "11.2.3",
+    "hash": "sha256-n0yChVlDYqiGryvrIvbsUaMD26HDkkqd2Lh8otZpmNo="
+  },
+  {
+    "pname": "Microsoft.Azure.Storage.DataMovement",
+    "version": "2.0.5",
+    "hash": "sha256-aUdNuYORBvKYDSMJZSFRhrTt0PJLgt1MwYRzK+ii6xk="
+  },
+  {
+    "pname": "Microsoft.Azure.Storage.File",
+    "version": "11.2.3",
+    "hash": "sha256-Aa1nYG0+uTiS/Rw2E+N86aDGnaJGFI6qnT5mh74cguc="
+  },
+  {
+    "pname": "Microsoft.Bcl.AsyncInterfaces",
+    "version": "1.1.1",
+    "hash": "sha256-fAcX4sxE0veWM1CZBtXR/Unky+6sE33yrV7ohrWGKig="
+  },
+  {
+    "pname": "Microsoft.Bcl.AsyncInterfaces",
+    "version": "5.0.0",
+    "hash": "sha256-bpJjcJSUSZH0GeOXoZI12xUQOf2SRtxG7sZV0dWS5TI="
+  },
+  {
+    "pname": "Microsoft.Bcl.AsyncInterfaces",
+    "version": "8.0.0",
+    "hash": "sha256-9aWmiwMJKrKr9ohD1KSuol37y+jdDxPGJct3m2/Bknw="
+  },
+  {
+    "pname": "Microsoft.Bcl.Cryptography",
+    "version": "9.0.10",
+    "hash": "sha256-mQt77cIDoHaGi+dWmRGMmIcTln3qs+6v95HwinVYqEw="
+  },
+  {
+    "pname": "Microsoft.BuildXL.Cache.ContentStore.Hashing",
+    "version": "0.1.0-20250109.1",
+    "hash": "sha256-er3eWXak7VY1lf5e0h0Zt7SufEX5jP/v3YAVLjIwUsw=",
+    "url": "https://pkgs.dev.azure.com/mseng/c86767d8-af79-4303-a7e6-21da0ba435e2/_packaging/61a4ae2c-15fb-4085-b7f6-0044b9eb7b85/nuget/v3/flat2/microsoft.buildxl.cache.contentstore.hashing/0.1.0-20250109.1/microsoft.buildxl.cache.contentstore.hashing.0.1.0-20250109.1.nupkg"
+  },
+  {
+    "pname": "Microsoft.BuildXL.Cache.ContentStore.UtilitiesCore",
+    "version": "0.1.0-20250109.1",
+    "hash": "sha256-zjfnOFUdDxgtlU10dZl1vsJ+LK5zqH9aFinAc/f69cA=",
+    "url": "https://pkgs.dev.azure.com/mseng/c86767d8-af79-4303-a7e6-21da0ba435e2/_packaging/61a4ae2c-15fb-4085-b7f6-0044b9eb7b85/nuget/v3/flat2/microsoft.buildxl.cache.contentstore.utilitiescore/0.1.0-20250109.1/microsoft.buildxl.cache.contentstore.utilitiescore.0.1.0-20250109.1.nupkg"
+  },
+  {
+    "pname": "Microsoft.CodeCoverage",
+    "version": "18.0.1",
+    "hash": "sha256-G6y5iyHZ3R2shlLCW/uTusio/UqcnWT79X+UAbxvDQY="
+  },
+  {
+    "pname": "Microsoft.CSharp",
+    "version": "4.0.1",
+    "hash": "sha256-0huoqR2CJ3Z9Q2peaKD09TV3E6saYSqDGZ290K8CrH8="
+  },
+  {
+    "pname": "Microsoft.CSharp",
+    "version": "4.3.0",
+    "hash": "sha256-a3dAiPaVuky0wpcHmpTVtAQJNGZ2v91/oArA+dpJgj8="
+  },
+  {
+    "pname": "Microsoft.CSharp",
+    "version": "4.5.0",
+    "hash": "sha256-dAhj/CgXG5VIy2dop1xplUsLje7uBPFjxasz9rdFIgY="
+  },
+  {
+    "pname": "Microsoft.DotNet.PlatformAbstractions",
+    "version": "1.1.0",
+    "hash": "sha256-bzFbB4N0WYc6Jjcou82Z0rrpgkF7A99TO/mzCMwMIa4="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "8.0.2",
+    "hash": "sha256-UfLfEQAkXxDaVPC7foE/J3FVEXd31Pu6uQIhTic3JgY="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "9.0.10",
+    "hash": "sha256-5rwFXG+Wjbf+TkXeWrkGVKV4wfvOryTPadEkEyPyKj4="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyModel",
+    "version": "1.1.0",
+    "hash": "sha256-PBkC5+9YhPiOI4nmEIJrY+vxuGjJGRYo35LgnxQ+s4k="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "8.0.3",
+    "hash": "sha256-5MSY1aEwUbRXehSPHYw0cBZyFcUH4jkgabddxhMiu3Q="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "9.0.10",
+    "hash": "sha256-PtYXXHi+mbdQMh2QtA57NbWlt+JEpXiey36zLzbKTmo="
+  },
+  {
+    "pname": "Microsoft.Extensions.ObjectPool",
+    "version": "5.0.10",
+    "hash": "sha256-tAjiU3w0hdPAGUitszxZ6jtEilRn977MY7N5eZMx0x0="
+  },
+  {
+    "pname": "Microsoft.Identity.Client",
+    "version": "4.54.1",
+    "hash": "sha256-J7A0UXQXpWs7A59iCejkfxt4wBw8C05yVXyH8+l867w="
+  },
+  {
+    "pname": "Microsoft.Identity.Client",
+    "version": "4.61.3",
+    "hash": "sha256-1cccC8EWlIQlJ3SSOB7CNImOYSaxsJpRHvlCgv2yOtA="
+  },
+  {
+    "pname": "Microsoft.Identity.Client",
+    "version": "4.77.1",
+    "hash": "sha256-Kj+pzEEhnr+ulzETuvOKmxmRfdYv5ZfToHc3AvyQEr0="
+  },
+  {
+    "pname": "Microsoft.Identity.Client.Broker",
+    "version": "4.77.1",
+    "hash": "sha256-ZttD8DujZB3HUx+oeADnkiMDLe8Wb2eFw03vlAtOLz4="
+  },
+  {
+    "pname": "Microsoft.Identity.Client.Extensions.Msal",
+    "version": "4.61.3",
+    "hash": "sha256-nFQ2C7S4BQ4nvQmGAc5Ar7/ynKyztvK7fPKrpJXaQFE="
+  },
+  {
+    "pname": "Microsoft.Identity.Client.Extensions.Msal",
+    "version": "4.77.1",
+    "hash": "sha256-s1JeDN3H3auUz2Js+ladXfwz0Z0AKIWxLPTb5+zE1TM="
+  },
+  {
+    "pname": "Microsoft.Identity.Client.NativeInterop",
+    "version": "0.19.4",
+    "hash": "sha256-f4FmUEUZ5O20itkik7noUzQdawKKVlmVsgebFE4PvWA="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Abstractions",
+    "version": "6.22.0",
+    "hash": "sha256-P+7razdzKHXujmkfYfw7ZCK/MvhqNqCJ9kuxFEUsiRg="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Abstractions",
+    "version": "6.32.0",
+    "hash": "sha256-xBmawStwUQIerg7L/C4EkWDiolK0TuuT9mFPNKGfZgU="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Abstractions",
+    "version": "6.35.0",
+    "hash": "sha256-bxyYu6/QgaA4TQYBr5d+bzICL+ktlkdy/tb/1fBu00Q="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Abstractions",
+    "version": "7.3.1",
+    "hash": "sha256-lbZKfnulWcM4Mxbz6Hkrp/lM41hsOfCnsHLEb+u2czc="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Abstractions",
+    "version": "8.14.0",
+    "hash": "sha256-bkCuz1Wj56N+LHWLvHKLcCtIRqBK+3k5vD2qfB7xXKk="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.JsonWebTokens",
+    "version": "6.32.0",
+    "hash": "sha256-QpQ8EFQB7L6DrgBvXYtl3bgZgXy3Q7ny0m3JFEl2mOA="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.JsonWebTokens",
+    "version": "7.3.1",
+    "hash": "sha256-C7uySnKBB0e5Wf6z8YNtjbtBbhalJMdqx0EWVcYy7Q4="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Logging",
+    "version": "6.32.0",
+    "hash": "sha256-trQQoVDN0GAffMV7zMJILiRm8gEnVpSlJn8/xajPxvI="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Logging",
+    "version": "7.3.1",
+    "hash": "sha256-6OHGsItAXicCSlW0ghCy5szNi6HwhlCmbykbN1O5yAw="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Tokens",
+    "version": "6.32.0",
+    "hash": "sha256-OV8wssdJzwesaKAaTmWGzHRbgz2qZEB8XSvbOXNDrIg="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Tokens",
+    "version": "7.3.1",
+    "hash": "sha256-qfTNU0g9QA8kV42VTAez1pSTmfFRJBbeTbGn/nfGFUU="
+  },
+  {
+    "pname": "Microsoft.NET.Test.Sdk",
+    "version": "18.0.1",
+    "hash": "sha256-0c3/rp9di0w7E5UmfRh6Prrm3Aeyi8NOj5bm2i6jAh0="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "1.0.1",
+    "hash": "sha256-mZotlGZqtrqDSoBrZhsxFe6fuOv5/BIo0w2Z2x0zVAU="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "1.0.1-rc2-24027",
+    "hash": "sha256-qNPzjQvYz+X3OGuN/cn3vHGVFkUH1lEPJtlRjbYrHKg="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "1.1.0",
+    "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "1.1.1",
+    "hash": "sha256-8hLiUKvy/YirCWlFwzdejD2Db3DaXhHxT7GSZx/znJg="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "2.0.0",
+    "hash": "sha256-IEvBk6wUXSdyCnkj6tHahOJv290tVVT8tyemYcR0Yro="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "3.1.0",
+    "hash": "sha256-cnygditsEaU86bnYtIthNMymAHqaT/sf9Gjykhzqgb0="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "5.0.0",
+    "hash": "sha256-LIcg1StDcQLPOABp4JRXIs837d7z0ia6+++3SF3jl1c="
+  },
+  {
+    "pname": "Microsoft.NETCore.Runtime",
+    "version": "1.0.2-rc2-24027",
+    "hash": "sha256-EO7lnnodbx7XgVWRtqQbYFwwbSFxGB9FRDSgYYJt90Y="
+  },
+  {
+    "pname": "Microsoft.NETCore.Runtime.CoreCLR",
+    "version": "1.0.2-rc2-24027",
+    "hash": "sha256-vZCfpwHH4vrzj9WPVJt4FeTjsjJf81op0D9Rt82XwBc="
+  },
+  {
+    "pname": "Microsoft.NETCore.Runtime.Native",
+    "version": "1.0.2-rc2-24027",
+    "hash": "sha256-VOuY8bICze650uP6BzrUc5j/saFidG304VMvaetaF4Y="
+  },
+  {
+    "pname": "Microsoft.NETCore.Targets",
+    "version": "1.0.1",
+    "hash": "sha256-lxxw/Gy32xHi0fLgFWNj4YTFBSBkjx5l6ucmbTyf7V4="
+  },
+  {
+    "pname": "Microsoft.NETCore.Targets",
+    "version": "1.0.1-rc2-24027",
+    "hash": "sha256-sv12e7PuIV06abQV2ms4fotpQCyuufMsIOWoqSUqJMg="
+  },
+  {
+    "pname": "Microsoft.NETCore.Targets",
+    "version": "1.1.0",
+    "hash": "sha256-0AqQ2gMS8iNlYkrD+BxtIg7cXMnr9xZHtKAuN4bjfaQ="
+  },
+  {
+    "pname": "Microsoft.NETCore.Targets",
+    "version": "1.1.3",
+    "hash": "sha256-WLsf1NuUfRWyr7C7Rl9jiua9jximnVvzy6nk2D2bVRc="
+  },
+  {
+    "pname": "Microsoft.NETCore.Windows.ApiSets",
+    "version": "1.0.1-rc2-24027",
+    "hash": "sha256-HezmYiv8wL03Ok3FFBtAULe2yOUjjXfj9wPHE8hNlQw="
+  },
+  {
+    "pname": "Microsoft.Security.Utilities.Core",
+    "version": "1.19.0",
+    "hash": "sha256-j2jLIevGVC3POANPtNLz5Egb73KE7ewKdhXOVvVv8OQ="
+  },
+  {
+    "pname": "Microsoft.TeamFoundation.DistributedTask.Common.Contracts",
+    "version": "19.230.0-preview",
+    "hash": "sha256-Mp6s2DlbAHIRHI63BnE/t845ZV/KXDG8lUUTO96fGB0="
+  },
+  {
+    "pname": "Microsoft.TeamFoundationServer.Client",
+    "version": "19.230.0-preview",
+    "hash": "sha256-TmaO7hHP1cleLKiK2JvStdRvNlJtOkWqhrlmZtW2nVc="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "11.0.0",
+    "hash": "sha256-Ix8XXXkEvbZJY5WADHiV5wlYY27m46GpOoyBYzN0CnA="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "18.0.1",
+    "hash": "sha256-oJbS7SZ46RzyOQ+gCysW7qJRy7V8RlQVa5d8uajb91M="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.TestHost",
+    "version": "18.0.1",
+    "hash": "sha256-OXYf5vg4piDr10ve0bZ2ZSb+nb3yOiHayJV3cu5sMV4="
+  },
+  {
+    "pname": "Microsoft.VisualStudio.Services.Client",
+    "version": "19.230.0-preview",
+    "hash": "sha256-oHOMbJ+6d/pOT4sMeEi6x1jgHa2YFqbzCRwTV2lDRcc="
+  },
+  {
+    "pname": "Microsoft.VisualStudio.Services.InteractiveClient",
+    "version": "19.230.0-preview",
+    "hash": "sha256-87A1g5NZsBoMxeyJ/auZAtdXiLS0xIczZSyU5Lond4A="
+  },
+  {
+    "pname": "Microsoft.Win32.Primitives",
+    "version": "4.0.1",
+    "hash": "sha256-B4t5El/ViBdxALMcpZulewc4j/3SIXf71HhJWhm4Ctk="
+  },
+  {
+    "pname": "Microsoft.Win32.Primitives",
+    "version": "4.0.1-rc2-24027",
+    "hash": "sha256-4M7HIA69KI8l00CxLC7+UQiXnNiaxG73qltPos0Ba+c="
+  },
+  {
+    "pname": "Microsoft.Win32.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-mBNDmPXNTW54XLnPAUwBRvkIORFM7/j0D0I2SyQPDEg="
+  },
+  {
+    "pname": "Microsoft.Win32.Registry",
+    "version": "4.7.0",
+    "hash": "sha256-+jWCwRqU/J/jLdQKDFm93WfIDrDMXMJ984UevaQMoi8="
+  },
+  {
+    "pname": "Microsoft.Win32.Registry",
+    "version": "5.0.0",
+    "hash": "sha256-9kylPGfKZc58yFqNKa77stomcoNnMeERXozWJzDcUIA="
+  },
+  {
+    "pname": "Microsoft.Win32.SystemEvents",
+    "version": "5.0.0",
+    "hash": "sha256-mGUKg+bmB5sE/DCwsTwCsbe00MCwpgxsVW3nCtQiSmo="
+  },
+  {
+    "pname": "Microsoft.Win32.SystemEvents",
+    "version": "6.0.0",
+    "hash": "sha256-N9EVZbl5w1VnMywGXyaVWzT9lh84iaJ3aD48hIBk1zA="
+  },
+  {
+    "pname": "Microsoft.Windows.Debuggers.SymstoreInterop",
+    "version": "1.0.1-netstandard2.0",
+    "hash": "sha256-VvgtglVoHwYM2IMC8+DxkcGIkbF6voI0n3KLUsSlWN0=",
+    "url": "https://pkgs.dev.azure.com/mseng/c86767d8-af79-4303-a7e6-21da0ba435e2/_packaging/61a4ae2c-15fb-4085-b7f6-0044b9eb7b85/nuget/v3/flat2/microsoft.windows.debuggers.symstoreinterop/1.0.1-netstandard2.0/microsoft.windows.debuggers.symstoreinterop.1.0.1-netstandard2.0.nupkg"
+  },
+  {
+    "pname": "Minimatch",
+    "version": "2.0.0",
+    "hash": "sha256-oG/s4O/iBEtWsTTe4wvUPfJiYt3oRlsGtALj8FfABM0="
+  },
+  {
+    "pname": "Mono.Posix.NETStandard",
+    "version": "1.0.0",
+    "hash": "sha256-/F61k7MY/fu2FcfW7CkyjuUroKwlYAXPQFVeDs1QknY="
+  },
+  {
+    "pname": "Mono.Unix",
+    "version": "7.1.0-final.1.21458.1",
+    "hash": "sha256-tm3niOm4OFCe/kL5M5zwCZgfHEaPtmDqsOLN6GExYHs="
+  },
+  {
+    "pname": "Moq",
+    "version": "4.20.70",
+    "hash": "sha256-O+Ed1Hv8fK8MKaRh7qFGbsSPaTAj4O+yaLQ/W/ju7ks="
+  },
+  {
+    "pname": "NCrontab.Signed",
+    "version": "3.3.2",
+    "hash": "sha256-StDm4YjHJVbw58pdNEbJX0FXtezT3626inqv+xbLVOY="
+  },
+  {
+    "pname": "NETStandard.Library",
+    "version": "1.5.0-rc2-24027",
+    "hash": "sha256-lddIyqj8Y3IexOm5I1hsE5w1/dOoOaNDHoUPI1vkX80="
+  },
+  {
+    "pname": "NETStandard.Library",
+    "version": "1.6.0",
+    "hash": "sha256-ExWI1EKDCRishcfAeHVS/RoJphqSqohmJIC/wz3ZtVo="
+  },
+  {
+    "pname": "NETStandard.Library",
+    "version": "1.6.1",
+    "hash": "sha256-iNan1ix7RtncGWC9AjAZ2sk70DoxOsmEOgQ10fXm4Pw="
+  },
+  {
+    "pname": "NETStandard.Library",
+    "version": "2.0.1",
+    "hash": "sha256-s4UiH848a+p2yWwMH+8PaYGnQL2qnY0GmixoeLvkhDQ="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "10.0.2",
+    "hash": "sha256-3sh8wVDIKnWDkS0l/C5eAvXdXDhjO52u/fu/CsoM6w8="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.2",
+    "hash": "sha256-ESyjt/R7y9dDvvz5Sftozk+e/3Otn38bOcLGGh69Ot0="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.3",
+    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.4",
+    "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "9.0.1",
+    "hash": "sha256-mYCBrgUhIJFzRuLLV9SIiIFHovzfR8Uuqfg6e08EnlU="
+  },
+  {
+    "pname": "Newtonsoft.Json.Bson",
+    "version": "1.0.1",
+    "hash": "sha256-qofIFqViDsdBOE/X0IvzfGUklSrULaH8MoZQ+YrcMOQ="
+  },
+  {
+    "pname": "runtime.any.System.Collections",
+    "version": "4.3.0",
+    "hash": "sha256-4PGZqyWhZ6/HCTF2KddDsbmTTjxs2oW79YfkberDZS8="
+  },
+  {
+    "pname": "runtime.any.System.Diagnostics.Tools",
+    "version": "4.3.0",
+    "hash": "sha256-8yLKFt2wQxkEf7fNfzB+cPUCjYn2qbqNgQ1+EeY2h/I="
+  },
+  {
+    "pname": "runtime.any.System.Diagnostics.Tracing",
+    "version": "4.3.0",
+    "hash": "sha256-dsmTLGvt8HqRkDWP8iKVXJCS+akAzENGXKPV18W2RgI="
+  },
+  {
+    "pname": "runtime.any.System.Globalization",
+    "version": "4.3.0",
+    "hash": "sha256-PaiITTFI2FfPylTEk7DwzfKeiA/g/aooSU1pDcdwWLU="
+  },
+  {
+    "pname": "runtime.any.System.Globalization.Calendars",
+    "version": "4.3.0",
+    "hash": "sha256-AYh39tgXJVFu8aLi9Y/4rK8yWMaza4S4eaxjfcuEEL4="
+  },
+  {
+    "pname": "runtime.any.System.IO",
+    "version": "4.3.0",
+    "hash": "sha256-vej7ySRhyvM3pYh/ITMdC25ivSd0WLZAaIQbYj/6HVE="
+  },
+  {
+    "pname": "runtime.any.System.Reflection",
+    "version": "4.3.0",
+    "hash": "sha256-ns6f++lSA+bi1xXgmW1JkWFb2NaMD+w+YNTfMvyAiQk="
+  },
+  {
+    "pname": "runtime.any.System.Reflection.Extensions",
+    "version": "4.3.0",
+    "hash": "sha256-Y2AnhOcJwJVYv7Rp6Jz6ma0fpITFqJW+8rsw106K2X8="
+  },
+  {
+    "pname": "runtime.any.System.Reflection.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-LkPXtiDQM3BcdYkAm5uSNOiz3uF4J45qpxn5aBiqNXQ="
+  },
+  {
+    "pname": "runtime.any.System.Resources.ResourceManager",
+    "version": "4.3.0",
+    "hash": "sha256-9EvnmZslLgLLhJ00o5MWaPuJQlbUFcUF8itGQNVkcQ4="
+  },
+  {
+    "pname": "runtime.any.System.Runtime",
+    "version": "4.3.0",
+    "hash": "sha256-qwhNXBaJ1DtDkuRacgHwnZmOZ1u9q7N8j0cWOLYOELM="
+  },
+  {
+    "pname": "runtime.any.System.Runtime.Handles",
+    "version": "4.3.0",
+    "hash": "sha256-PQRACwnSUuxgVySO1840KvqCC9F8iI9iTzxNW0RcBS4="
+  },
+  {
+    "pname": "runtime.any.System.Runtime.InteropServices",
+    "version": "4.3.0",
+    "hash": "sha256-Kaw5PnLYIiqWbsoF3VKJhy7pkpoGsUwn4ZDCKscbbzA="
+  },
+  {
+    "pname": "runtime.any.System.Text.Encoding",
+    "version": "4.3.0",
+    "hash": "sha256-Q18B9q26MkWZx68exUfQT30+0PGmpFlDgaF0TnaIGCs="
+  },
+  {
+    "pname": "runtime.any.System.Text.Encoding.Extensions",
+    "version": "4.3.0",
+    "hash": "sha256-6MYj0RmLh4EVqMtO/MRqBi0HOn5iG4x9JimgCCJ+EFM="
+  },
+  {
+    "pname": "runtime.any.System.Threading.Tasks",
+    "version": "4.3.0",
+    "hash": "sha256-agdOM0NXupfHbKAQzQT8XgbI9B8hVEh+a/2vqeHctg4="
+  },
+  {
+    "pname": "runtime.any.System.Threading.Timer",
+    "version": "4.3.0",
+    "hash": "sha256-BgHxXCIbicVZtpgMimSXixhFC3V+p5ODqeljDjO8hCs="
+  },
+  {
+    "pname": "runtime.debian.8-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-LXUPLX3DJxsU1Pd3UwjO1PO9NM2elNEDXeu2Mu/vNps="
+  },
+  {
+    "pname": "runtime.debian.8-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.2",
+    "hash": "sha256-EbnOqPOrAgI9eNheXLR++VnY4pHzMsEKw1dFPJ/Fl2c="
+  },
+  {
+    "pname": "runtime.fedora.23-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-qeSqaUI80+lqw5MK4vMpmO0CZaqrmYktwp6L+vQAb0I="
+  },
+  {
+    "pname": "runtime.fedora.23-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.2",
+    "hash": "sha256-mVg02TNvJc1BuHU03q3fH3M6cMgkKaQPBxraSHl/Btg="
+  },
+  {
+    "pname": "runtime.fedora.24-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-SrHqT9wrCBsxILWtaJgGKd6Odmxm8/Mh7Kh0CUkZVzA="
+  },
+  {
+    "pname": "runtime.fedora.24-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.2",
+    "hash": "sha256-g9Uiikrl+M40hYe0JMlGHe/lrR0+nN05YF64wzLmBBA="
+  },
+  {
+    "pname": "runtime.native.System",
+    "version": "4.0.0",
+    "hash": "sha256-bmaM0ovT4X4aqDJOR255Yda/u3fmHZskU++lMnsy894="
+  },
+  {
+    "pname": "runtime.native.System",
+    "version": "4.0.0-rc2-24027",
+    "hash": "sha256-6d9iqiiubD6doM/hAMBCcaJXsfDjM6lFQq3h8sJsdlg="
+  },
+  {
+    "pname": "runtime.native.System",
+    "version": "4.3.0",
+    "hash": "sha256-ZBZaodnjvLXATWpXXakFgcy6P+gjhshFXmglrL5xD5Y="
+  },
+  {
+    "pname": "runtime.native.System.Data.SqlClient.sni",
+    "version": "4.7.0",
+    "hash": "sha256-cj0+BpmoibwOWj2wNXwONJeTGosmFwhD349zPjNaBK0="
+  },
+  {
+    "pname": "runtime.native.System.IO.Compression",
+    "version": "4.1.0",
+    "hash": "sha256-085JrZxNEwIHdBWKKKFsh1JzpF0AblvrUsz5T8kH4jQ="
+  },
+  {
+    "pname": "runtime.native.System.IO.Compression",
+    "version": "4.1.0-rc2-24027",
+    "hash": "sha256-K6EYoo5ETbRJmpJpJv8XtPIlnIIHT8tJZgj9rFcBzeI="
+  },
+  {
+    "pname": "runtime.native.System.IO.Compression",
+    "version": "4.3.0",
+    "hash": "sha256-DWnXs4vlKoU6WxxvCArTJupV6sX3iBbZh8SbqfHace8="
+  },
+  {
+    "pname": "runtime.native.System.Net.Http",
+    "version": "4.0.1",
+    "hash": "sha256-5nWnTQrA1T6t9r8MqIiV4yTNu+IH0of2OX1qteoS+8E="
+  },
+  {
+    "pname": "runtime.native.System.Net.Http",
+    "version": "4.0.1-rc2-24027",
+    "hash": "sha256-JohcBXtu0U6nddl4zw0StyaCF6ea28Dko7i5TEiR7zY="
+  },
+  {
+    "pname": "runtime.native.System.Net.Http",
+    "version": "4.3.0",
+    "hash": "sha256-c556PyheRwpYhweBjSfIwEyZHnAUB8jWioyKEcp/2dg="
+  },
+  {
+    "pname": "runtime.native.System.Security.Cryptography",
+    "version": "4.0.0",
+    "hash": "sha256-6Q8eYzC32BbGIiTHoQaE6B3cD81vYQcH5SCswYRSp0w="
+  },
+  {
+    "pname": "runtime.native.System.Security.Cryptography",
+    "version": "4.0.0-rc2-24027",
+    "hash": "sha256-v8qBCFtIdYHWiaQCulwWtgvw8bsCogcE6zJYnLc4bV4="
+  },
+  {
+    "pname": "runtime.native.System.Security.Cryptography.Apple",
+    "version": "4.3.0",
+    "hash": "sha256-2IhBv0i6pTcOyr8FFIyfPEaaCHUmJZ8DYwLUwJ+5waw="
+  },
+  {
+    "pname": "runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-Jy01KhtcCl2wjMpZWH+X3fhHcVn+SyllWFY8zWlz/6I="
+  },
+  {
+    "pname": "runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.2",
+    "hash": "sha256-xqF6LbbtpzNC9n1Ua16PnYgXHU0LvblEROTfK4vIxX8="
+  },
+  {
+    "pname": "runtime.opensuse.13.2-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-wyv00gdlqf8ckxEdV7E+Ql9hJIoPcmYEuyeWb5Oz3mM="
+  },
+  {
+    "pname": "runtime.opensuse.13.2-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.2",
+    "hash": "sha256-aJBu6Frcg6webvzVcKNoUP1b462OAqReF2giTSyBzCQ="
+  },
+  {
+    "pname": "runtime.opensuse.42.1-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-zi+b4sCFrA9QBiSGDD7xPV27r3iHGlV99gpyVUjRmc4="
+  },
+  {
+    "pname": "runtime.opensuse.42.1-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.2",
+    "hash": "sha256-Mpt7KN2Kq51QYOEVesEjhWcCGTqWckuPf8HlQ110qLY="
+  },
+  {
+    "pname": "runtime.osx.10.10-x64.runtime.native.System.Security.Cryptography.Apple",
+    "version": "4.3.0",
+    "hash": "sha256-serkd4A7F6eciPiPJtUyJyxzdAtupEcWIZQ9nptEzIM="
+  },
+  {
+    "pname": "runtime.osx.10.10-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-gybQU6mPgaWV3rBG2dbH6tT3tBq8mgze3PROdsuWnX0="
+  },
+  {
+    "pname": "runtime.osx.10.10-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.2",
+    "hash": "sha256-JvMltmfVC53mCZtKDHE69G3RT6Id28hnskntP9MMP9U="
+  },
+  {
+    "pname": "runtime.rhel.7-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-VsP72GVveWnGUvS/vjOQLv1U80H2K8nZ4fDAmI61Hm4="
+  },
+  {
+    "pname": "runtime.rhel.7-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.2",
+    "hash": "sha256-QfFxWTVRNBhN4Dm1XRbCf+soNQpy81PsZed3x6op/bI="
+  },
+  {
+    "pname": "runtime.ubuntu.14.04-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-4yKGa/IrNCKuQ3zaDzILdNPD32bNdy6xr5gdJigyF5g="
+  },
+  {
+    "pname": "runtime.ubuntu.14.04-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.2",
+    "hash": "sha256-EaJHVc9aDZ6F7ltM2JwlIuiJvqM67CKRq682iVSo+pU="
+  },
+  {
+    "pname": "runtime.ubuntu.16.04-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-HmdJhhRsiVoOOCcUvAwdjpMRiyuSwdcgEv2j9hxi+Zc="
+  },
+  {
+    "pname": "runtime.ubuntu.16.04-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.2",
+    "hash": "sha256-PHR0+6rIjJswn89eoiWYY1DuU8u6xRJLrtjykAMuFmA="
+  },
+  {
+    "pname": "runtime.ubuntu.16.10-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-pVFUKuPPIx0edQKjzRon3zKq8zhzHEzko/lc01V/jdw="
+  },
+  {
+    "pname": "runtime.ubuntu.16.10-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.2",
+    "hash": "sha256-LFkh7ua7R4rI5w2KGjcHlGXLecsncCy6kDXLuy4qD/Q="
+  },
+  {
+    "pname": "runtime.unix.Microsoft.Win32.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-LZb23lRXzr26tRS5aA0xyB08JxiblPDoA7HBvn6awXg="
+  },
+  {
+    "pname": "runtime.unix.System.Console",
+    "version": "4.3.1",
+    "hash": "sha256-dxyn/1Px4FKLZ2QMUrkFpW619Y1lhPeTiGLWYM6IbpY="
+  },
+  {
+    "pname": "runtime.unix.System.Diagnostics.Debug",
+    "version": "4.3.0",
+    "hash": "sha256-ReoazscfbGH+R6s6jkg5sIEHWNEvjEoHtIsMbpc7+tI="
+  },
+  {
+    "pname": "runtime.unix.System.IO.FileSystem",
+    "version": "4.3.0",
+    "hash": "sha256-Pf4mRl6YDK2x2KMh0WdyNgv0VUNdSKVDLlHqozecy5I="
+  },
+  {
+    "pname": "runtime.unix.System.Net.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-pHJ+I6i16MV6m77uhTC6GPY6jWGReE3SSP3fVB59ti0="
+  },
+  {
+    "pname": "runtime.unix.System.Net.Sockets",
+    "version": "4.3.0",
+    "hash": "sha256-IvgOeA2JuBjKl5yAVGjPYMPDzs9phb3KANs95H9v1w4="
+  },
+  {
+    "pname": "runtime.unix.System.Private.Uri",
+    "version": "4.3.0",
+    "hash": "sha256-c5tXWhE/fYbJVl9rXs0uHh3pTsg44YD1dJvyOA0WoMs="
+  },
+  {
+    "pname": "runtime.unix.System.Runtime.Extensions",
+    "version": "4.3.0",
+    "hash": "sha256-l8S9gt6dk3qYG6HYonHtdlYtBKyPb29uQ6NDjmrt3V4="
+  },
+  {
+    "pname": "runtime.win-arm64.runtime.native.System.Data.SqlClient.sni",
+    "version": "4.4.0",
+    "hash": "sha256-8xGiqk5g4kM79//SirozmDtDpqwVXH3CmvIs7GNwfh0="
+  },
+  {
+    "pname": "runtime.win-x64.runtime.native.System.Data.SqlClient.sni",
+    "version": "4.4.0",
+    "hash": "sha256-HoXKGBkue0RJT1SZxAliVmT5rbfU3xD8mH8hfCvRxwQ="
+  },
+  {
+    "pname": "runtime.win-x86.runtime.native.System.Data.SqlClient.sni",
+    "version": "4.4.0",
+    "hash": "sha256-jPnWzDcbufO51GLGjynWHy0b+5PBqNxM+VKmSrObeUw="
+  },
+  {
+    "pname": "RuntimeContracts",
+    "version": "0.5.0",
+    "hash": "sha256-vjb7ezkMw4YDNBM03FdxKbT3Ua2ccM1vTPgcjP6HRLA="
+  },
+  {
+    "pname": "RuntimeContracts.Analyzer",
+    "version": "0.4.0",
+    "hash": "sha256-WtXTqCEVWB2sCTn8SzeA+cOqhgtN4zSgn1y5ma2JZNQ="
+  },
+  {
+    "pname": "System.AppContext",
+    "version": "4.1.0",
+    "hash": "sha256-v6YfyfrKmhww+EYHUq6cwYUMj00MQ6SOfJtcGVRlYzs="
+  },
+  {
+    "pname": "System.AppContext",
+    "version": "4.1.0-rc2-24027",
+    "hash": "sha256-Tym1nDr/5+VQUa1041eqtfIGF2FJ911V5L8oEZ4eHTA="
+  },
+  {
+    "pname": "System.AppContext",
+    "version": "4.3.0",
+    "hash": "sha256-yg95LNQOwFlA1tWxXdQkVyJqT4AnoDc+ACmrNvzGiZg="
+  },
+  {
+    "pname": "System.Buffers",
+    "version": "4.0.0",
+    "hash": "sha256-+YUymoyS0O+xVyF2+LiAdZlMww8nofPN4ja9ylYqRo8="
+  },
+  {
+    "pname": "System.Buffers",
+    "version": "4.0.0-rc2-24027",
+    "hash": "sha256-V2pNSn3VniEXZmQzgqU3FTQSqitOEpTGgbHPe5BXFtc="
+  },
+  {
+    "pname": "System.Buffers",
+    "version": "4.3.0",
+    "hash": "sha256-XqZWb4Kd04960h4U9seivjKseGA/YEIpdplfHYHQ9jk="
+  },
+  {
+    "pname": "System.ClientModel",
+    "version": "1.0.0",
+    "hash": "sha256-yHb72M/Z8LeSZea9TKw2eD0SdYEoCNwVw6Z3695SC2Y="
+  },
+  {
+    "pname": "System.ClientModel",
+    "version": "1.8.0",
+    "hash": "sha256-ZWVhuw3IRk9rZXkXERhesEET2KMMzHjUH/HDI288WK8="
+  },
+  {
+    "pname": "System.CodeDom",
+    "version": "4.7.0",
+    "hash": "sha256-4lO4CQyyqvwSG/EtNsRTQsbwyiY5pr225kAQXvlDkNE="
+  },
+  {
+    "pname": "System.Collections",
+    "version": "4.0.11",
+    "hash": "sha256-puoFMkx4Z55C1XPxNw3np8nzNGjH+G24j43yTIsDRL0="
+  },
+  {
+    "pname": "System.Collections",
+    "version": "4.0.11-rc2-24027",
+    "hash": "sha256-GCoP5iuHXa1T8fJjqfK1X1OwdFeZHTFS3qwOH497V0Y="
+  },
+  {
+    "pname": "System.Collections",
+    "version": "4.3.0",
+    "hash": "sha256-afY7VUtD6w/5mYqrce8kQrvDIfS2GXDINDh73IjxJKc="
+  },
+  {
+    "pname": "System.Collections.Concurrent",
+    "version": "4.0.12",
+    "hash": "sha256-zIEM7AB4SyE9u6G8+o+gCLLwkgi6+3rHQVPdn/dEwB8="
+  },
+  {
+    "pname": "System.Collections.Concurrent",
+    "version": "4.0.12-rc2-24027",
+    "hash": "sha256-BCPzxT4h6f9tV0sqxE5uwlDsGrkpZ19ZWjutTQ4uDHo="
+  },
+  {
+    "pname": "System.Collections.Concurrent",
+    "version": "4.3.0",
+    "hash": "sha256-KMY5DfJnDeIsa13DpqvyN8NkReZEMAFnlmNglVoFIXI="
+  },
+  {
+    "pname": "System.Collections.Immutable",
+    "version": "10.0.0",
+    "hash": "sha256-d2uz1k6zU3YWGGRYru6upMFpBqbAVs54n/O3OVNxuFE="
+  },
+  {
+    "pname": "System.Collections.Immutable",
+    "version": "8.0.0",
+    "hash": "sha256-F7OVjKNwpqbUh8lTidbqJWYi476nsq9n+6k0+QVRo3w="
+  },
+  {
+    "pname": "System.Collections.NonGeneric",
+    "version": "4.3.0",
+    "hash": "sha256-8/yZmD4jjvq7m68SPkJZLBQ79jOTOyT5lyzX4SCYAx8="
+  },
+  {
+    "pname": "System.Collections.Specialized",
+    "version": "4.3.0",
+    "hash": "sha256-QNg0JJNx+zXMQ26MJRPzH7THdtqjrNtGLUgaR1SdvOk="
+  },
+  {
+    "pname": "System.ComponentModel",
+    "version": "4.3.0",
+    "hash": "sha256-i00uujMO4JEDIEPKLmdLY3QJ6vdSpw6Gh9oOzkFYBiU="
+  },
+  {
+    "pname": "System.ComponentModel.Annotations",
+    "version": "5.0.0",
+    "hash": "sha256-0pST1UHgpeE6xJrYf5R+U7AwIlH3rVC3SpguilI/MAg="
+  },
+  {
+    "pname": "System.ComponentModel.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-IOMJleuIBppmP4ECB3uftbdcgL7CCd56+oAD/Sqrbus="
+  },
+  {
+    "pname": "System.ComponentModel.TypeConverter",
+    "version": "4.3.0",
+    "hash": "sha256-PSDiPYt8PgTdTUBz+GH6lHCaM1YgfObneHnZsc8Fz54="
+  },
+  {
+    "pname": "System.Configuration.ConfigurationManager",
+    "version": "6.0.1",
+    "hash": "sha256-U/0HyekAZK5ya2VNfGA1HeuQyJChoaqcoIv57xLpzLQ="
+  },
+  {
+    "pname": "System.Console",
+    "version": "4.0.0",
+    "hash": "sha256-jtZfT/TpJtLisV/y5Mk3IfCpE79zwhBYXtyGP9jC3Xo="
+  },
+  {
+    "pname": "System.Console",
+    "version": "4.0.0-rc2-24027",
+    "hash": "sha256-AYG01PY+ZNvGfvHZADPxbQR27gH4ZpGvY0WDrUYYVRw="
+  },
+  {
+    "pname": "System.Console",
+    "version": "4.3.0",
+    "hash": "sha256-Xh3PPBZr0pDbDaK8AEHbdGz7ePK6Yi1ZyRWI1JM6mbo="
+  },
+  {
+    "pname": "System.Data.SqlClient",
+    "version": "4.8.5",
+    "hash": "sha256-SqR3ONiFnvGLGWxB5Zy0JqS/icIbSezVMd4RJ63V5Z0="
+  },
+  {
+    "pname": "System.Data.SqlClient",
+    "version": "4.8.6",
+    "hash": "sha256-Qc/yco3e0+6jP8UiMA0ERlfSEKdINv0BmHixh9Z8fJQ="
+  },
+  {
+    "pname": "System.Diagnostics.Debug",
+    "version": "4.0.11",
+    "hash": "sha256-P+rSQJVoN6M56jQbs76kZ9G3mAWFdtF27P/RijN8sj4="
+  },
+  {
+    "pname": "System.Diagnostics.Debug",
+    "version": "4.0.11-rc2-24027",
+    "hash": "sha256-CiEy6bAdvVz9/rgpOoPRK8SjaJ+6yoKYT3yR+dsEP4c="
+  },
+  {
+    "pname": "System.Diagnostics.Debug",
+    "version": "4.3.0",
+    "hash": "sha256-fkA79SjPbSeiEcrbbUsb70u9B7wqbsdM9s1LnoKj0gM="
+  },
+  {
+    "pname": "System.Diagnostics.DiagnosticSource",
+    "version": "4.0.0",
+    "hash": "sha256-dYh9UoFesuGcHY+ewsI+z2WnNy+bwHPsHQ3t85cbzNg="
+  },
+  {
+    "pname": "System.Diagnostics.DiagnosticSource",
+    "version": "4.0.0-rc2-24027",
+    "hash": "sha256-/JTEQpKI+6VQ78eTdEQOEhWEgDZ0kRzAqe18tXuQP7I="
+  },
+  {
+    "pname": "System.Diagnostics.DiagnosticSource",
+    "version": "4.3.0",
+    "hash": "sha256-OFJRb0ygep0Z3yDBLwAgM/Tkfs4JCDtsNhwDH9cd1Xw="
+  },
+  {
+    "pname": "System.Diagnostics.DiagnosticSource",
+    "version": "5.0.0",
+    "hash": "sha256-6mW3N6FvcdNH/pB58pl+pFSCGWgyaP4hfVtC/SMWDV4="
+  },
+  {
+    "pname": "System.Diagnostics.DiagnosticSource",
+    "version": "6.0.1",
+    "hash": "sha256-Xi8wrUjVlioz//TPQjFHqcV/QGhTqnTfUcltsNlcCJ4="
+  },
+  {
+    "pname": "System.Diagnostics.DiagnosticSource",
+    "version": "9.0.10",
+    "hash": "sha256-ymCYR4tWCaLW1gGIuLPKqzVMCabvHR31WI1gb0ZBRpY="
+  },
+  {
+    "pname": "System.Diagnostics.EventLog",
+    "version": "6.0.0",
+    "hash": "sha256-zUXIQtAFKbiUMKCrXzO4mOTD5EUphZzghBYKXprowSM="
+  },
+  {
+    "pname": "System.Diagnostics.Tools",
+    "version": "4.0.1",
+    "hash": "sha256-vSBqTbmWXylvRa37aWyktym+gOpsvH43mwr6A962k6U="
+  },
+  {
+    "pname": "System.Diagnostics.Tools",
+    "version": "4.0.1-rc2-24027",
+    "hash": "sha256-ZbujsDeNv/Vj9EqqLxB01AjC+p9Xx2P+n27ewAxqDyA="
+  },
+  {
+    "pname": "System.Diagnostics.Tools",
+    "version": "4.3.0",
+    "hash": "sha256-gVOv1SK6Ape0FQhCVlNOd9cvQKBvMxRX9K0JPVi8w0Y="
+  },
+  {
+    "pname": "System.Diagnostics.Tracing",
+    "version": "4.1.0",
+    "hash": "sha256-JA0jJcLbU3zh52ub3zweob2EVHvxOqiC6SCYHrY5WbQ="
+  },
+  {
+    "pname": "System.Diagnostics.Tracing",
+    "version": "4.1.0-rc2-24027",
+    "hash": "sha256-pkKcVfskyL57QvM2VyqsS2jYz6bE1NL2gsB6VCkRDCg="
+  },
+  {
+    "pname": "System.Diagnostics.Tracing",
+    "version": "4.3.0",
+    "hash": "sha256-hCETZpHHGVhPYvb4C0fh4zs+8zv4GPoixagkLZjpa9Q="
+  },
+  {
+    "pname": "System.Drawing.Common",
+    "version": "5.0.0",
+    "hash": "sha256-8PgFBZ3Agd+UI9IMxr4fRIW8IA1hqCl15nqlLTJETzk="
+  },
+  {
+    "pname": "System.Drawing.Common",
+    "version": "6.0.0",
+    "hash": "sha256-/9EaAbEeOjELRSMZaImS1O8FmUe8j4WuFUw1VOrPyAo="
+  },
+  {
+    "pname": "System.Dynamic.Runtime",
+    "version": "4.0.11",
+    "hash": "sha256-qWqFVxuXioesVftv2RVJZOnmojUvRjb7cS3Oh3oTit4="
+  },
+  {
+    "pname": "System.Dynamic.Runtime",
+    "version": "4.3.0",
+    "hash": "sha256-k75gjOYimIQtLBD5NDzwwi3ZMUBPRW3jmc3evDMMJbU="
+  },
+  {
+    "pname": "System.Formats.Asn1",
+    "version": "9.0.10",
+    "hash": "sha256-hPvY9hKsDEbNyyzaaMImebYTQWLWD/AOjtru+a4NsIc="
+  },
+  {
+    "pname": "System.Globalization",
+    "version": "4.0.11",
+    "hash": "sha256-rbSgc2PIEc2c2rN6LK3qCREAX3DqA2Nq1WcLrZYsDBw="
+  },
+  {
+    "pname": "System.Globalization",
+    "version": "4.0.11-rc2-24027",
+    "hash": "sha256-9sLqNlbC6lG30dwyGI62ZeLsKJjLnfVd+1UXlGkwgXo="
+  },
+  {
+    "pname": "System.Globalization",
+    "version": "4.3.0",
+    "hash": "sha256-caL0pRmFSEsaoeZeWN5BTQtGrAtaQPwFi8YOZPZG5rI="
+  },
+  {
+    "pname": "System.Globalization.Calendars",
+    "version": "4.0.1",
+    "hash": "sha256-EJN3LbN+b0O9Dr2eg7kfThCYpne0iJ/H/GIyUTNVYC8="
+  },
+  {
+    "pname": "System.Globalization.Calendars",
+    "version": "4.0.1-rc2-24027",
+    "hash": "sha256-s3z6l6fJhYcUijzFKOcBxsQONAZBnxGYj8eUliMWGXI="
+  },
+  {
+    "pname": "System.Globalization.Calendars",
+    "version": "4.3.0",
+    "hash": "sha256-uNOD0EOVFgnS2fMKvMiEtI9aOw00+Pfy/H+qucAQlPc="
+  },
+  {
+    "pname": "System.Globalization.Extensions",
+    "version": "4.0.1",
+    "hash": "sha256-zLtkPryJwqTGcJqMC6zoMMvMrT+aAL5GoumjmMtqUEI="
+  },
+  {
+    "pname": "System.Globalization.Extensions",
+    "version": "4.3.0",
+    "hash": "sha256-mmJWA27T0GRVuFP9/sj+4TrR4GJWrzNIk2PDrbr7RQk="
+  },
+  {
+    "pname": "System.IdentityModel.Tokens.Jwt",
+    "version": "6.32.0",
+    "hash": "sha256-LHCrHdaWdNL6b9Q2ufr/QKz57uE3+dnWkMOm228safc="
+  },
+  {
+    "pname": "System.IdentityModel.Tokens.Jwt",
+    "version": "7.3.1",
+    "hash": "sha256-Si60aDtJSjvXvY5ZkVQKF3JzxAkmkAKOw5D/q8CwuyQ="
+  },
+  {
+    "pname": "System.IO",
+    "version": "4.1.0",
+    "hash": "sha256-V6oyQFwWb8NvGxAwvzWnhPxy9dKOfj/XBM3tEC5aHrw="
+  },
+  {
+    "pname": "System.IO",
+    "version": "4.1.0-rc2-24027",
+    "hash": "sha256-RMvF7LpD7bgXYXUIew2ipUHNVJuY57FsD4K+QY6tmGc="
+  },
+  {
+    "pname": "System.IO",
+    "version": "4.3.0",
+    "hash": "sha256-ruynQHekFP5wPrDiVyhNiRIXeZ/I9NpjK5pU+HPDiRY="
+  },
+  {
+    "pname": "System.IO.Compression",
+    "version": "4.1.0",
+    "hash": "sha256-UT4KEfJNZOk7b4X0AqLFUsqfHu6myVH/BhbRKYc+1Uc="
+  },
+  {
+    "pname": "System.IO.Compression",
+    "version": "4.1.0-rc2-24027",
+    "hash": "sha256-MqoONpuEllR/UxNmrxa5DN70PvdidVnBbh3GwVv/RR8="
+  },
+  {
+    "pname": "System.IO.Compression",
+    "version": "4.3.0",
+    "hash": "sha256-f5PrQlQgj5Xj2ZnHxXW8XiOivaBvfqDao9Sb6AVinyA="
+  },
+  {
+    "pname": "System.IO.Compression.ZipFile",
+    "version": "4.0.1",
+    "hash": "sha256-An0Twb9JODl/nuVm6MR0kJ3aj4WxGpI/1/vVp5b94kA="
+  },
+  {
+    "pname": "System.IO.Compression.ZipFile",
+    "version": "4.0.1-rc2-24027",
+    "hash": "sha256-Qo8rUJidNubr1C4HFSJmmCDm852maI81+Fo5m5Pb5lo="
+  },
+  {
+    "pname": "System.IO.Compression.ZipFile",
+    "version": "4.3.0",
+    "hash": "sha256-WQl+JgWs+GaRMeiahTFUbrhlXIHapzcpTFXbRvAtvvs="
+  },
+  {
+    "pname": "System.IO.FileSystem",
+    "version": "4.0.1",
+    "hash": "sha256-4VKXFgcGYCTWVXjAlniAVq0dO3o5s8KHylg2wg2/7k0="
+  },
+  {
+    "pname": "System.IO.FileSystem",
+    "version": "4.0.1-rc2-24027",
+    "hash": "sha256-ZhqSoNHIoBGF9nkRF+0XTg849hLVM2ppoGmzZbUe/EI="
+  },
+  {
+    "pname": "System.IO.FileSystem",
+    "version": "4.3.0",
+    "hash": "sha256-vNIYnvlayuVj0WfRfYKpDrhDptlhp1pN8CYmlVd2TXw="
+  },
+  {
+    "pname": "System.IO.FileSystem.AccessControl",
+    "version": "5.0.0",
+    "hash": "sha256-c9MlDKJfj63YRvl7brRBNs59olrmbL+G1A6oTS8ytEc="
+  },
+  {
+    "pname": "System.IO.FileSystem.AccessControl",
+    "version": "6.0.0-preview.5.21301.5",
+    "hash": "sha256-oHuWTF2OTGQlLr9tBIybWu9r96NQp3tRLuS2j38ajzI="
+  },
+  {
+    "pname": "System.IO.FileSystem.Primitives",
+    "version": "4.0.1",
+    "hash": "sha256-IpigKMomqb6pmYWkrlf0ZdpILtRluX2cX5sOKVW0Feg="
+  },
+  {
+    "pname": "System.IO.FileSystem.Primitives",
+    "version": "4.0.1-rc2-24027",
+    "hash": "sha256-rLcU9Nc9AhGvEX7RMsq+3hlrFu109cp0evHh7nLXAxM="
+  },
+  {
+    "pname": "System.IO.FileSystem.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-LMnfg8Vwavs9cMnq9nNH8IWtAtSfk0/Fy4s4Rt9r1kg="
+  },
+  {
+    "pname": "System.IO.FileSystem.Watcher",
+    "version": "4.0.0-rc2-24027",
+    "hash": "sha256-pM7zabzbCBc6V9/yQdbf/f5kie5M/ADCb9kJwgEmUDw="
+  },
+  {
+    "pname": "System.Linq",
+    "version": "4.1.0",
+    "hash": "sha256-ZQpFtYw5N1F1aX0jUK3Tw+XvM5tnlnshkTCNtfVA794="
+  },
+  {
+    "pname": "System.Linq",
+    "version": "4.1.0-rc2-24027",
+    "hash": "sha256-RFhAtAGpWDdUfsdIqal/E7LmrN1SjE8ZZOoAvIHXi0U="
+  },
+  {
+    "pname": "System.Linq",
+    "version": "4.3.0",
+    "hash": "sha256-R5uiSL3l6a3XrXSSL6jz+q/PcyVQzEAByiuXZNSqD/A="
+  },
+  {
+    "pname": "System.Linq.Async",
+    "version": "4.0.0",
+    "hash": "sha256-gwtUiCdqfgIH/c0u4S+8f4zBikfQ28dgjTuK+qUQ4bI="
+  },
+  {
+    "pname": "System.Linq.Expressions",
+    "version": "4.1.0",
+    "hash": "sha256-7zqB+FXgkvhtlBzpcZyd81xczWP0D3uWssyAGw3t7b4="
+  },
+  {
+    "pname": "System.Linq.Expressions",
+    "version": "4.3.0",
+    "hash": "sha256-+3pvhZY7rip8HCbfdULzjlC9FPZFpYoQxhkcuFm2wk8="
+  },
+  {
+    "pname": "System.Management",
+    "version": "4.7.0",
+    "hash": "sha256-xlhUFuRnZ0szVtLXbZ5fuDQFPr3dKQJwjBQdaqgMhis="
+  },
+  {
+    "pname": "System.Memory",
+    "version": "4.5.4",
+    "hash": "sha256-3sCEfzO4gj5CYGctl9ZXQRRhwAraMQfse7yzKoRe65E="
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
+    "pname": "System.Memory.Data",
+    "version": "1.0.2",
+    "hash": "sha256-XiVrVQZQIz4NgjiK/wtH8iZhhOZ9MJ+X2hL2/8BrGN0="
+  },
+  {
+    "pname": "System.Memory.Data",
+    "version": "8.0.1",
+    "hash": "sha256-cxYZL0Trr6RBplKmECv94ORuyjrOM6JB0D/EwmBSisg="
+  },
+  {
+    "pname": "System.Net.Http",
+    "version": "4.0.1-rc2-24027",
+    "hash": "sha256-H1ZBmxiqeLt7EfLJ26x4YkgME4CcDhQ9yc2fObQqP8k="
+  },
+  {
+    "pname": "System.Net.Http",
+    "version": "4.1.0",
+    "hash": "sha256-y6PnGuObJvOkhl9CXNFJQcV3SXuEz5yRLOCxGGTEucQ="
+  },
+  {
+    "pname": "System.Net.Http",
+    "version": "4.3.0",
+    "hash": "sha256-UoBB7WPDp2Bne/fwxKF0nE8grJ6FzTMXdT/jfsphj8Q="
+  },
+  {
+    "pname": "System.Net.Http",
+    "version": "4.3.4",
+    "hash": "sha256-FMoU0K7nlPLxoDju0NL21Wjlga9GpnAoQjsFhFYYt00="
+  },
+  {
+    "pname": "System.Net.NameResolution",
+    "version": "4.3.0",
+    "hash": "sha256-eGZwCBExWsnirWBHyp2sSSSXp6g7I6v53qNmwPgtJ5c="
+  },
+  {
+    "pname": "System.Net.Primitives",
+    "version": "4.0.11",
+    "hash": "sha256-2YSijNhCdw/ZU2yfH7vE+ReA8pgxRCXPnWr+ab36v4M="
+  },
+  {
+    "pname": "System.Net.Primitives",
+    "version": "4.0.11-rc2-24027",
+    "hash": "sha256-dUdzPk1YHcPavC0U+5b4/r0cICwAcOZOTMOksRgRm5s="
+  },
+  {
+    "pname": "System.Net.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-MY7Z6vOtFMbEKaLW9nOSZeAjcWpwCtdO7/W1mkGZBzE="
+  },
+  {
+    "pname": "System.Net.Sockets",
+    "version": "4.1.0",
+    "hash": "sha256-muK7oXIX7ykqhXskuUt0KX6Hzg5VogJhUS0JiOB2BY0="
+  },
+  {
+    "pname": "System.Net.Sockets",
+    "version": "4.1.0-rc2-24027",
+    "hash": "sha256-GgOSOyyZzXQw6ubXl5iZeQ8Rx3ZTWdlZ5dCeUPdaUxg="
+  },
+  {
+    "pname": "System.Net.Sockets",
+    "version": "4.3.0",
+    "hash": "sha256-il7dr5VT/QWDg/0cuh+4Es2u8LY//+qqiY9BZmYxSus="
+  },
+  {
+    "pname": "System.Numerics.Vectors",
+    "version": "4.5.0",
+    "hash": "sha256-qdSTIFgf2htPS+YhLGjAGiLN8igCYJnCCo6r78+Q+c8="
+  },
+  {
+    "pname": "System.ObjectModel",
+    "version": "4.0.12",
+    "hash": "sha256-MudZ/KYcvYsn2cST3EE049mLikrNkmE7QoUoYKKby+s="
+  },
+  {
+    "pname": "System.ObjectModel",
+    "version": "4.0.12-rc2-24027",
+    "hash": "sha256-clMUSdm6joAqjATtOdNPbfrrJj8aQwLGmulHx1VCtxg="
+  },
+  {
+    "pname": "System.ObjectModel",
+    "version": "4.3.0",
+    "hash": "sha256-gtmRkWP2Kwr3nHtDh0yYtce38z1wrGzb6fjm4v8wN6Q="
+  },
+  {
+    "pname": "System.Private.DataContractSerialization",
+    "version": "4.3.0",
+    "hash": "sha256-vNlHUKkaFvhiVnTY0JNsNT5E6TW9CFRzTqVcufGN0hk="
+  },
+  {
+    "pname": "System.Private.ServiceModel",
+    "version": "4.10.0",
+    "hash": "sha256-SIUm4sBAdr1cVtGIXC6sHI6nBi0NWQ6Tuo4TSXaFiAA="
+  },
+  {
+    "pname": "System.Private.Uri",
+    "version": "4.3.2",
+    "hash": "sha256-jB2+W3tTQ6D9XHy5sEFMAazIe1fu2jrENUO0cb48OgU="
+  },
+  {
+    "pname": "System.Reflection",
+    "version": "4.1.0",
+    "hash": "sha256-idZHGH2Yl/hha1CM4VzLhsaR8Ljo/rV7TYe7mwRJSMs="
+  },
+  {
+    "pname": "System.Reflection",
+    "version": "4.1.0-rc2-24027",
+    "hash": "sha256-IkIon2wBRzj7FKhdVQtW10K5qZoQaDa/eClwhiPyJxw="
+  },
+  {
+    "pname": "System.Reflection",
+    "version": "4.3.0",
+    "hash": "sha256-NQSZRpZLvtPWDlvmMIdGxcVuyUnw92ZURo0hXsEshXY="
+  },
+  {
+    "pname": "System.Reflection.DispatchProxy",
+    "version": "4.7.1",
+    "hash": "sha256-Oi+l32p73ZxwcB6GrSS2m25BccfpuwbY4eyFEwUe0IM="
+  },
+  {
+    "pname": "System.Reflection.Emit",
+    "version": "4.0.1",
+    "hash": "sha256-F1MvYoQWHCY89/O4JBwswogitqVvKuVfILFqA7dmuHk="
+  },
+  {
+    "pname": "System.Reflection.Emit",
+    "version": "4.3.0",
+    "hash": "sha256-5LhkDmhy2FkSxulXR+bsTtMzdU3VyyuZzsxp7/DwyIU="
+  },
+  {
+    "pname": "System.Reflection.Emit.ILGeneration",
+    "version": "4.0.1",
+    "hash": "sha256-YG+eJBG5P+5adsHiw/lhJwvREnvdHw6CJyS8ZV4Ujd0="
+  },
+  {
+    "pname": "System.Reflection.Emit.ILGeneration",
+    "version": "4.3.0",
+    "hash": "sha256-mKRknEHNls4gkRwrEgi39B+vSaAz/Gt3IALtS98xNnA="
+  },
+  {
+    "pname": "System.Reflection.Emit.Lightweight",
+    "version": "4.0.1",
+    "hash": "sha256-uVvNOnL64CPqsgZP2OLqNmxdkZl6Q0fTmKmv9gcBi+g="
+  },
+  {
+    "pname": "System.Reflection.Emit.Lightweight",
+    "version": "4.3.0",
+    "hash": "sha256-rKx4a9yZKcajloSZHr4CKTVJ6Vjh95ni+zszPxWjh2I="
+  },
+  {
+    "pname": "System.Reflection.Extensions",
+    "version": "4.0.1",
+    "hash": "sha256-NsfmzM9G/sN3H8X2cdnheTGRsh7zbRzvegnjDzDH/FQ="
+  },
+  {
+    "pname": "System.Reflection.Extensions",
+    "version": "4.0.1-rc2-24027",
+    "hash": "sha256-Z1vlqmgENByTMp4/hJdmNWArg5vtwRPUVVuA1Tg//1E="
+  },
+  {
+    "pname": "System.Reflection.Extensions",
+    "version": "4.3.0",
+    "hash": "sha256-mMOCYzUenjd4rWIfq7zIX9PFYk/daUyF0A8l1hbydAk="
+  },
+  {
+    "pname": "System.Reflection.Metadata",
+    "version": "8.0.0",
+    "hash": "sha256-dQGC30JauIDWNWXMrSNOJncVa1umR1sijazYwUDdSIE="
+  },
+  {
+    "pname": "System.Reflection.Primitives",
+    "version": "4.0.1",
+    "hash": "sha256-SFSfpWEyCBMAOerrMCOiKnpT+UAWTvRcmoRquJR6Vq0="
+  },
+  {
+    "pname": "System.Reflection.Primitives",
+    "version": "4.0.1-rc2-24027",
+    "hash": "sha256-6F/rGfa8Z7BXelXI59xP1SeP/nSScYRpcsnohKLkS/Y="
+  },
+  {
+    "pname": "System.Reflection.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-5ogwWB4vlQTl3jjk1xjniG2ozbFIjZTL9ug0usZQuBM="
+  },
+  {
+    "pname": "System.Reflection.TypeExtensions",
+    "version": "4.3.0",
+    "hash": "sha256-4U4/XNQAnddgQIHIJq3P2T80hN0oPdU2uCeghsDTWng="
+  },
+  {
+    "pname": "System.Reflection.TypeExtensions",
+    "version": "4.4.0",
+    "hash": "sha256-sGgfV4pG9Kr+PLAR/DyRGiTP09Tkvol9U/WLSwkPOVk="
+  },
+  {
+    "pname": "System.Resources.ResourceManager",
+    "version": "4.0.1",
+    "hash": "sha256-cZ2/3/fczLjEpn6j3xkgQV9ouOVjy4Kisgw5xWw9kSw="
+  },
+  {
+    "pname": "System.Resources.ResourceManager",
+    "version": "4.0.1-rc2-24027",
+    "hash": "sha256-shu9/tOiZVjniS0YzQq+qe2+sCuqXRtTUJZNCcvEkxo="
+  },
+  {
+    "pname": "System.Resources.ResourceManager",
+    "version": "4.3.0",
+    "hash": "sha256-idiOD93xbbrbwwSnD4mORA9RYi/D/U48eRUsn/WnWGo="
+  },
+  {
+    "pname": "System.Runtime",
+    "version": "4.1.0",
+    "hash": "sha256-FViNGM/4oWtlP6w0JC0vJU+k9efLKZ+yaXrnEeabDQo="
+  },
+  {
+    "pname": "System.Runtime",
+    "version": "4.1.0-rc2-24027",
+    "hash": "sha256-z1c95ZkPupGWen++eWisSr2+5I9cszS++9Ki5XyEr7w="
+  },
+  {
+    "pname": "System.Runtime",
+    "version": "4.3.0",
+    "hash": "sha256-51813WXpBIsuA6fUtE5XaRQjcWdQ2/lmEokJt97u0Rg="
+  },
+  {
+    "pname": "System.Runtime",
+    "version": "4.3.1",
+    "hash": "sha256-R9T68AzS1PJJ7v6ARz9vo88pKL1dWqLOANg4pkQjkA0="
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
+    "pname": "System.Runtime.Extensions",
+    "version": "4.1.0",
+    "hash": "sha256-X7DZ5CbPY7jHs20YZ7bmcXs9B5Mxptu/HnBUvUnNhGc="
+  },
+  {
+    "pname": "System.Runtime.Extensions",
+    "version": "4.1.0-rc2-24027",
+    "hash": "sha256-14jHFNeSD1ldMvMqmwlaoClRSwGJnPU4Y7eFoaNhZCY="
+  },
+  {
+    "pname": "System.Runtime.Extensions",
+    "version": "4.3.0",
+    "hash": "sha256-wLDHmozr84v1W2zYCWYxxj0FR0JDYHSVRaRuDm0bd/o="
+  },
+  {
+    "pname": "System.Runtime.Handles",
+    "version": "4.0.1",
+    "hash": "sha256-j2QgVO9ZOjv7D1het98CoFpjoYgxjupuIhuBUmLLH7w="
+  },
+  {
+    "pname": "System.Runtime.Handles",
+    "version": "4.0.1-rc2-24027",
+    "hash": "sha256-WDiJSk/d8B6YPe/kSBbR8+Dl6xar96Jk3FD5rF5VhFM="
+  },
+  {
+    "pname": "System.Runtime.Handles",
+    "version": "4.3.0",
+    "hash": "sha256-KJ5aXoGpB56Y6+iepBkdpx/AfaJDAitx4vrkLqR7gms="
+  },
+  {
+    "pname": "System.Runtime.InteropServices",
+    "version": "4.1.0",
+    "hash": "sha256-QceAYlJvkPRJc/+5jR+wQpNNI3aqGySWWSO30e/FfQY="
+  },
+  {
+    "pname": "System.Runtime.InteropServices",
+    "version": "4.1.0-rc2-24027",
+    "hash": "sha256-dCm1Ff2hQlzgpJB080eiCU0xGoRmbTcCDs1kf3yDt2w="
+  },
+  {
+    "pname": "System.Runtime.InteropServices",
+    "version": "4.3.0",
+    "hash": "sha256-8sDH+WUJfCR+7e4nfpftj/+lstEiZixWUBueR2zmHgI="
+  },
+  {
+    "pname": "System.Runtime.InteropServices.PInvoke",
+    "version": "4.0.0-rc2-24027",
+    "hash": "sha256-mYxrkfrMRtcDNQ4T1rvjdWl9Mr3lErPoonTfa/LmT2M="
+  },
+  {
+    "pname": "System.Runtime.InteropServices.RuntimeInformation",
+    "version": "4.0.0",
+    "hash": "sha256-5j53amb76A3SPiE3B0llT2XPx058+CgE7OXL4bLalT4="
+  },
+  {
+    "pname": "System.Runtime.InteropServices.RuntimeInformation",
+    "version": "4.0.0-rc2-24027",
+    "hash": "sha256-wg61j8juezMl2W1R6aAG6fmsv9UINJ39i/s5qN7C7w4="
+  },
+  {
+    "pname": "System.Runtime.InteropServices.RuntimeInformation",
+    "version": "4.3.0",
+    "hash": "sha256-MYpl6/ZyC6hjmzWRIe+iDoldOMW1mfbwXsduAnXIKGA="
+  },
+  {
+    "pname": "System.Runtime.Loader",
+    "version": "4.3.0",
+    "hash": "sha256-syG1GTFjYbwX146BD/L7t55j+DZqpHDc6z28kdSNzx0="
+  },
+  {
+    "pname": "System.Runtime.Numerics",
+    "version": "4.0.1",
+    "hash": "sha256-1pJt5ZGxLPTX1mjOi8qZPXyyOMkYV0NstoUCv91HYPg="
+  },
+  {
+    "pname": "System.Runtime.Numerics",
+    "version": "4.0.1-rc2-24027",
+    "hash": "sha256-8BUhfRa4wI+l/nqHEy7MTQooekJYlNSaCKtWL+1hc74="
+  },
+  {
+    "pname": "System.Runtime.Numerics",
+    "version": "4.3.0",
+    "hash": "sha256-P5jHCgMbgFMYiONvzmaKFeOqcAIDPu/U8bOVrNPYKqc="
+  },
+  {
+    "pname": "System.Runtime.Serialization.Formatters",
+    "version": "4.3.0",
+    "hash": "sha256-Feic7MGKVG4imh7kpLkPHmApQzYjq7SxHnazh2wZkoQ="
+  },
+  {
+    "pname": "System.Runtime.Serialization.Primitives",
+    "version": "4.1.1",
+    "hash": "sha256-80B05oxJbPLGq2pGOSl6NlZvintX9A1CNpna2aN0WRA="
+  },
+  {
+    "pname": "System.Runtime.Serialization.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-zu5m1M9usend+i9sbuD6Xbizdo8Z6N5PEF9DAtEVewc="
+  },
+  {
+    "pname": "System.Runtime.Serialization.Xml",
+    "version": "4.3.0",
+    "hash": "sha256-0bp8xtv2cP/IuxaBF8xkyYYD8N6w1wVX8wzpAwXtTKw="
+  },
+  {
+    "pname": "System.Security.AccessControl",
+    "version": "4.7.0",
+    "hash": "sha256-/9ZCPIHLdhzq7OW4UKqTsR0O93jjHd6BRG1SRwgHE1g="
+  },
+  {
+    "pname": "System.Security.AccessControl",
+    "version": "5.0.0",
+    "hash": "sha256-ueSG+Yn82evxyGBnE49N4D+ngODDXgornlBtQ3Omw54="
+  },
+  {
+    "pname": "System.Security.AccessControl",
+    "version": "6.0.0",
+    "hash": "sha256-qOyWEBbNr3EjyS+etFG8/zMbuPjA+O+di717JP9Cxyg="
+  },
+  {
+    "pname": "System.Security.AccessControl",
+    "version": "6.0.0-preview.5.21301.5",
+    "hash": "sha256-/rXZ6FJNEN3EuqOsCgCuypBOpA0hQyYIQXbsGccfLow="
+  },
+  {
+    "pname": "System.Security.Claims",
+    "version": "4.3.0",
+    "hash": "sha256-Fua/rDwAqq4UByRVomAxMPmDBGd5eImRqHVQIeSxbks="
+  },
+  {
+    "pname": "System.Security.Cryptography.Algorithms",
+    "version": "4.1.0-rc2-24027",
+    "hash": "sha256-J9gRIwNLfdvYBXIomXlHFUBZsl/xpvykNUsC95lVeKA="
+  },
+  {
+    "pname": "System.Security.Cryptography.Algorithms",
+    "version": "4.2.0",
+    "hash": "sha256-BelNIpEyToEp/VYKnje/q1P7KNEpQNtOzGPU18pLGpE="
+  },
+  {
+    "pname": "System.Security.Cryptography.Algorithms",
+    "version": "4.3.0",
+    "hash": "sha256-tAJvNSlczYBJ3Ed24Ae27a55tq/n4D3fubNQdwcKWA8="
+  },
+  {
+    "pname": "System.Security.Cryptography.Cng",
+    "version": "4.2.0",
+    "hash": "sha256-7F+m3HnmBsgE4xWF8FeCGlaEgQM3drqA6HEaQr6MEoU="
+  },
+  {
+    "pname": "System.Security.Cryptography.Cng",
+    "version": "4.3.0",
+    "hash": "sha256-u17vy6wNhqok91SrVLno2M1EzLHZm6VMca85xbVChsw="
+  },
+  {
+    "pname": "System.Security.Cryptography.Cng",
+    "version": "4.5.0",
+    "hash": "sha256-9llRbEcY1fHYuTn3vGZaCxsFxSAqXl4bDA6Rz9b0pN4="
+  },
+  {
+    "pname": "System.Security.Cryptography.Cng",
+    "version": "5.0.0",
+    "hash": "sha256-nOJP3vdmQaYA07TI373OvZX6uWshETipvi5KpL7oExo="
+  },
+  {
+    "pname": "System.Security.Cryptography.Csp",
+    "version": "4.0.0",
+    "hash": "sha256-WHyR6vVK3zaT4De7jgQFUar1P5fiX9ECwiVkJDFFm7M="
+  },
+  {
+    "pname": "System.Security.Cryptography.Csp",
+    "version": "4.0.0-rc2-24027",
+    "hash": "sha256-pQ3xA86nJTVx+/PvkZKlUhsFGVI2Dq8lLHQ4aLdP3lo="
+  },
+  {
+    "pname": "System.Security.Cryptography.Csp",
+    "version": "4.3.0",
+    "hash": "sha256-oefdTU/Z2PWU9nlat8uiRDGq/PGZoSPRgkML11pmvPQ="
+  },
+  {
+    "pname": "System.Security.Cryptography.Encoding",
+    "version": "4.0.0",
+    "hash": "sha256-ZO7ha39J5uHkIF2RoEKv/bW/bLbVvYMO4+rWyYsKHik="
+  },
+  {
+    "pname": "System.Security.Cryptography.Encoding",
+    "version": "4.0.0-rc2-24027",
+    "hash": "sha256-HMUslrwNDeHC88WHbvesoQsu0KRMQvbvddblnUoYyKU="
+  },
+  {
+    "pname": "System.Security.Cryptography.Encoding",
+    "version": "4.3.0",
+    "hash": "sha256-Yuge89N6M+NcblcvXMeyHZ6kZDfwBv3LPMDiF8HhJss="
+  },
+  {
+    "pname": "System.Security.Cryptography.OpenSsl",
+    "version": "4.0.0",
+    "hash": "sha256-mLijAozynzjiOMyh2P5BHcfVq3Ovd0T/phG08SIbXZs="
+  },
+  {
+    "pname": "System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-DL+D2sc2JrQiB4oAcUggTFyD8w3aLEjJfod5JPe+Oz4="
+  },
+  {
+    "pname": "System.Security.Cryptography.OpenSsl",
+    "version": "5.0.0",
+    "hash": "sha256-yprw1SpkT25xpHsGHXO5RYfeZa/ea7CxEdRp4X7GUHE="
+  },
+  {
+    "pname": "System.Security.Cryptography.Pkcs",
+    "version": "6.0.1",
+    "hash": "sha256-OJ4NJ8E/8l86aR+Hsw+k/7II63Y/zPS+MgC+UfeCXHM="
+  },
+  {
+    "pname": "System.Security.Cryptography.Pkcs",
+    "version": "9.0.10",
+    "hash": "sha256-Hgs2WRGyiDDc8HcQOoP4Yi0eM3N892AkvVUTLD1MQx8="
+  },
+  {
+    "pname": "System.Security.Cryptography.Primitives",
+    "version": "4.0.0",
+    "hash": "sha256-sEdPftfTxQd/8DpdpqUZC2XWC0SjVCPqAkEleLl17EQ="
+  },
+  {
+    "pname": "System.Security.Cryptography.Primitives",
+    "version": "4.0.0-rc2-24027",
+    "hash": "sha256-yGXyNxLkzb1lTgoJmQVhy4wRiWCgZRYwdQJr+gb3/Js="
+  },
+  {
+    "pname": "System.Security.Cryptography.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-fnFi7B3SnVj5a+BbgXnbjnGNvWrCEU6Hp/wjsjWz318="
+  },
+  {
+    "pname": "System.Security.Cryptography.ProtectedData",
+    "version": "4.7.0",
+    "hash": "sha256-dZfs5q3Ij1W1eJCfYjxI2o+41aSiFpaAugpoECaCOug="
+  },
+  {
+    "pname": "System.Security.Cryptography.ProtectedData",
+    "version": "6.0.0",
+    "hash": "sha256-Wi9I9NbZlpQDXgS7Kl06RIFxY/9674S7hKiYw5EabRY="
+  },
+  {
+    "pname": "System.Security.Cryptography.X509Certificates",
+    "version": "4.1.0",
+    "hash": "sha256-sBUUhJP+yYDXvcjNMKqNpn8yzGUpVABwK9vVUvYKjzI="
+  },
+  {
+    "pname": "System.Security.Cryptography.X509Certificates",
+    "version": "4.1.0-rc2-24027",
+    "hash": "sha256-f8rbyEs2DFn35KDqrKTFe33P5uteu0ynIVP9cW5i3b0="
+  },
+  {
+    "pname": "System.Security.Cryptography.X509Certificates",
+    "version": "4.3.0",
+    "hash": "sha256-MG3V/owDh273GCUPsGGraNwaVpcydupl3EtPXj6TVG0="
+  },
+  {
+    "pname": "System.Security.Cryptography.Xml",
+    "version": "5.0.0",
+    "hash": "sha256-0LyU7KmpFRFZFCugAgDnp93Unw3rL4hFSqx6GNqov9o="
+  },
+  {
+    "pname": "System.Security.Cryptography.Xml",
+    "version": "6.0.1",
+    "hash": "sha256-spXV8cWZu0V3liek1936REtdpvS4fQwc98JvacO1oJU="
+  },
+  {
+    "pname": "System.Security.Permissions",
+    "version": "5.0.0",
+    "hash": "sha256-BI1Js3L4R32UkKOLMTAVpXzGlQ27m+oaYHSV3J+iQfc="
+  },
+  {
+    "pname": "System.Security.Permissions",
+    "version": "6.0.0",
+    "hash": "sha256-/MMvtFWGN/vOQfjXdOhet1gsnMgh6lh5DCHimVsnVEs="
+  },
+  {
+    "pname": "System.Security.Principal",
+    "version": "4.3.0",
+    "hash": "sha256-rjudVUHdo8pNJg2EVEn0XxxwNo5h2EaYo+QboPkXlYk="
+  },
+  {
+    "pname": "System.Security.Principal.Windows",
+    "version": "4.3.0",
+    "hash": "sha256-mbdLVUcEwe78p3ZnB6jYsizNEqxMaCAWI3tEQNhRQAE="
+  },
+  {
+    "pname": "System.Security.Principal.Windows",
+    "version": "4.7.0",
+    "hash": "sha256-rWBM2U8Kq3rEdaa1MPZSYOOkbtMGgWyB8iPrpIqmpqg="
+  },
+  {
+    "pname": "System.Security.Principal.Windows",
+    "version": "5.0.0",
+    "hash": "sha256-CBOQwl9veFkrKK2oU8JFFEiKIh/p+aJO+q9Tc2Q/89Y="
+  },
+  {
+    "pname": "System.Security.Principal.Windows",
+    "version": "6.0.0-preview.5.21301.5",
+    "hash": "sha256-p0ROK7zJPz4EmNdjgAz2eX8dOMVHhpvQLTU7JveMceA="
+  },
+  {
+    "pname": "System.ServiceModel.Primitives",
+    "version": "4.10.0",
+    "hash": "sha256-3AzRMkvZ/44Gfcsx/RKH7k4Yb74WFJSPr9CelyIFK6g="
+  },
+  {
+    "pname": "System.ServiceProcess.ServiceController",
+    "version": "6.0.1",
+    "hash": "sha256-ZYf+7ln6IlrSZHnoFvZyootRMsLqcUaZduJnh6mz25Y="
+  },
+  {
+    "pname": "System.Text.Encoding",
+    "version": "4.0.11",
+    "hash": "sha256-PEailOvG05CVgPTyKLtpAgRydlSHmtd5K0Y8GSHY2Lc="
+  },
+  {
+    "pname": "System.Text.Encoding",
+    "version": "4.0.11-rc2-24027",
+    "hash": "sha256-ben6VIUK1kGIM+oyrI1/uWiWbDkQkLQeipU3A1ajamI="
+  },
+  {
+    "pname": "System.Text.Encoding",
+    "version": "4.3.0",
+    "hash": "sha256-GctHVGLZAa/rqkBNhsBGnsiWdKyv6VDubYpGkuOkBLg="
+  },
+  {
+    "pname": "System.Text.Encoding.CodePages",
+    "version": "4.4.0",
+    "hash": "sha256-zD24blG8xhAcL9gC4UTGKetd8c3LO0nv22nKTp2Vfx0="
+  },
+  {
+    "pname": "System.Text.Encoding.Extensions",
+    "version": "4.0.11",
+    "hash": "sha256-+kf7J3dEhgCbnCM5vHYlsTm5/R/Ud0Jr6elpHm922iI="
+  },
+  {
+    "pname": "System.Text.Encoding.Extensions",
+    "version": "4.0.11-rc2-24027",
+    "hash": "sha256-RuPjac8RkzhLsw53CvNzauxEg1ZFwL5A0Yh4B+FgsQs="
+  },
+  {
+    "pname": "System.Text.Encoding.Extensions",
+    "version": "4.3.0",
+    "hash": "sha256-vufHXg8QAKxHlujPHHcrtGwAqFmsCD6HKjfDAiHyAYc="
+  },
+  {
+    "pname": "System.Text.Encodings.Web",
+    "version": "4.7.2",
+    "hash": "sha256-CUZOulSeRy1CGBm7mrNrTumA9od9peKiIDR/Nb1B4io="
+  },
+  {
+    "pname": "System.Text.Json",
+    "version": "4.7.2",
+    "hash": "sha256-xA8PZwxX9iOJvPbfdi7LWjM2RMVJ7hmtEqS9JvgNsoM="
+  },
+  {
+    "pname": "System.Text.RegularExpressions",
+    "version": "4.3.1",
+    "hash": "sha256-DxsEZ0nnPozyC1W164yrMUXwnAdHShS9En7ImD/GJMM="
+  },
+  {
+    "pname": "System.Threading",
+    "version": "4.0.11",
+    "hash": "sha256-mob1Zv3qLQhQ1/xOLXZmYqpniNUMCfn02n8ZkaAhqac="
+  },
+  {
+    "pname": "System.Threading",
+    "version": "4.0.11-rc2-24027",
+    "hash": "sha256-OJJ4f+gNzCZruuOvhnZG9uOU3whSVEKafMoTVbH6RCk="
+  },
+  {
+    "pname": "System.Threading",
+    "version": "4.3.0",
+    "hash": "sha256-ZDQ3dR4pzVwmaqBg4hacZaVenQ/3yAF/uV7BXZXjiWc="
+  },
+  {
+    "pname": "System.Threading.Overlapped",
+    "version": "4.0.1-rc2-24027",
+    "hash": "sha256-t208VVN55HF8/9hRsizw5TQBdpUP7XifFbETNnlX2qo="
+  },
+  {
+    "pname": "System.Threading.Tasks",
+    "version": "4.0.11",
+    "hash": "sha256-5SLxzFg1df6bTm2t09xeI01wa5qQglqUwwJNlQPJIVs="
+  },
+  {
+    "pname": "System.Threading.Tasks",
+    "version": "4.0.11-rc2-24027",
+    "hash": "sha256-ADtupyd4h9YLTqIE9t/30CrUka0+CFI9C9KP2ttvTzs="
+  },
+  {
+    "pname": "System.Threading.Tasks",
+    "version": "4.3.0",
+    "hash": "sha256-Z5rXfJ1EXp3G32IKZGiZ6koMjRu0n8C1NGrwpdIen4w="
+  },
+  {
+    "pname": "System.Threading.Tasks.Dataflow",
+    "version": "9.0.6",
+    "hash": "sha256-j2VeMWhhsMlNd8ta0kgz3TFJPOivE5fahwq8Cbh/Egc="
+  },
+  {
+    "pname": "System.Threading.Tasks.Extensions",
+    "version": "4.0.0",
+    "hash": "sha256-+YdcPkMhZhRbMZHnfsDwpNbUkr31X7pQFGxXYcAPZbE="
+  },
+  {
+    "pname": "System.Threading.Tasks.Extensions",
+    "version": "4.3.0",
+    "hash": "sha256-X2hQ5j+fxcmnm88Le/kSavjiGOmkcumBGTZKBLvorPc="
+  },
+  {
+    "pname": "System.Threading.Tasks.Extensions",
+    "version": "4.5.4",
+    "hash": "sha256-owSpY8wHlsUXn5xrfYAiu847L6fAKethlvYx97Ri1ng="
+  },
+  {
+    "pname": "System.Threading.Tasks.Extensions",
+    "version": "4.6.3",
+    "hash": "sha256-GrySx1F6Ah6tfnnQt/PHC+dbzg+sfP47OOFX0yJF/xo="
+  },
+  {
+    "pname": "System.Threading.Thread",
+    "version": "4.0.0-rc2-24027",
+    "hash": "sha256-4iDhV/xeRrJXxWqWOtLWuMP63UoB2fVSHXWIQuowab8="
+  },
+  {
+    "pname": "System.Threading.ThreadPool",
+    "version": "4.3.0",
+    "hash": "sha256-wW0QdvssRoaOfQLazTGSnwYTurE4R8FxDx70pYkL+gg="
+  },
+  {
+    "pname": "System.Threading.Timer",
+    "version": "4.0.1",
+    "hash": "sha256-5lU6zt1O9JDSPr2KAHw4BYgysHnt0yyZrMNa5IIjxZY="
+  },
+  {
+    "pname": "System.Threading.Timer",
+    "version": "4.0.1-rc2-24027",
+    "hash": "sha256-B3qiX7GvZ6wU9lyg4BEQhspVq0LGcF/W4H+4RwWJfBo="
+  },
+  {
+    "pname": "System.Threading.Timer",
+    "version": "4.3.0",
+    "hash": "sha256-pmhslmhQhP32TWbBzoITLZ4BoORBqYk25OWbru04p9s="
+  },
+  {
+    "pname": "System.Windows.Extensions",
+    "version": "5.0.0",
+    "hash": "sha256-fzWnaRBCDuoq3hQsGIi0PvCEJN7yGaaJvlU6pq4052A="
+  },
+  {
+    "pname": "System.Windows.Extensions",
+    "version": "6.0.0",
+    "hash": "sha256-N+qg1E6FDJ9A9L50wmVt3xPQV8ZxlG1xeXgFuxO+yfM="
+  },
+  {
+    "pname": "System.Xml.ReaderWriter",
+    "version": "4.0.11",
+    "hash": "sha256-haZAFFQ9Sl2DhfvEbdx2YRqKEoxNMU5STaqpMmXw0zA="
+  },
+  {
+    "pname": "System.Xml.ReaderWriter",
+    "version": "4.0.11-rc2-24027",
+    "hash": "sha256-jYxZjqyHIpC4g3QngWbA3joMg0DQBRWeyWviauJ73G8="
+  },
+  {
+    "pname": "System.Xml.ReaderWriter",
+    "version": "4.3.0",
+    "hash": "sha256-QQ8KgU0lu4F5Unh+TbechO//zaAGZ4MfgvW72Cn1hzA="
+  },
+  {
+    "pname": "System.Xml.XDocument",
+    "version": "4.0.11",
+    "hash": "sha256-KPz1kxe0RUBM+aoktJ/f9p51GudMERU8Pmwm//HdlFg="
+  },
+  {
+    "pname": "System.Xml.XDocument",
+    "version": "4.0.11-rc2-24027",
+    "hash": "sha256-P9yCIlkbOAhF03mTF/T+iLKEXSIcncoVDbgbplykb+c="
+  },
+  {
+    "pname": "System.Xml.XDocument",
+    "version": "4.3.0",
+    "hash": "sha256-rWtdcmcuElNOSzCehflyKwHkDRpiOhJJs8CeQ0l1CCI="
+  },
+  {
+    "pname": "System.Xml.XmlDocument",
+    "version": "4.3.0",
+    "hash": "sha256-kbuV4Y7rVJkfMp2Kgoi8Zvdatm9CZNmlKB3GZgANvy4="
+  },
+  {
+    "pname": "System.Xml.XmlSerializer",
+    "version": "4.3.0",
+    "hash": "sha256-IqTGPENWYoI06x2NHFPVtHlLEq9tazbom32bFLom6h4="
+  },
+  {
+    "pname": "System.Xml.XPath",
+    "version": "4.3.0",
+    "hash": "sha256-kd1JMqj6obhxzEPRJeYvcUyJqkOs/9A0UOQccC6oYrM="
+  },
+  {
+    "pname": "System.Xml.XPath.XmlDocument",
+    "version": "4.3.0",
+    "hash": "sha256-NWPne5KQuqUt7WvaRT1KX3kkpWv6EPTHcI6CO/GBNME="
+  },
+  {
+    "pname": "vss-api-netcore",
+    "version": "0.5.270-private",
+    "hash": "sha256-z25HPMW5orr8w3+5r5ty3FCjj5p+jpS0vjBK7gpLg98=",
+    "url": "https://pkgs.dev.azure.com/mseng/c86767d8-af79-4303-a7e6-21da0ba435e2/_packaging/61a4ae2c-15fb-4085-b7f6-0044b9eb7b85/nuget/v3/flat2/vss-api-netcore/0.5.270-private/vss-api-netcore.0.5.270-private.nupkg"
+  },
+  {
+    "pname": "xunit",
+    "version": "2.2.0",
+    "hash": "sha256-jwMoNdY7goFsWE00XzB+gCosmI/6kogQFyXie94C32g="
+  },
+  {
+    "pname": "xunit.abstractions",
+    "version": "2.0.1",
+    "hash": "sha256-v5iPVeoUFsZp9zQMt3rg6xgw6UwF4VMIgzVYFIeb/zA="
+  },
+  {
+    "pname": "xunit.assert",
+    "version": "2.2.0",
+    "hash": "sha256-hMqJYdu8XXBTunV7Zfzy0V+uc6HgpBTCZj/4MYXqnx4="
+  },
+  {
+    "pname": "xunit.core",
+    "version": "2.2.0",
+    "hash": "sha256-qO5crLRlFvTpBLCogPHLEYTzQT0V4UaukXkHCfGUGBo="
+  },
+  {
+    "pname": "xunit.extensibility.core",
+    "version": "2.2.0",
+    "hash": "sha256-et3Se7paKJlg8Ha4Xr9+He40M6vblxyOwS2BQxOgLlE="
+  },
+  {
+    "pname": "xunit.extensibility.execution",
+    "version": "2.2.0",
+    "hash": "sha256-BCt7rslK7jGH6xFSVTDrE3R3qyHgumC65hpilDwqKpI="
+  },
+  {
+    "pname": "xunit.runner.visualstudio",
+    "version": "2.2.0",
+    "hash": "sha256-NbO/gvG3nd5JfBdwU1O9q8GtqjlZMOlqtBBY38cTciM="
+  },
+  {
+    "pname": "YamlDotNet.Signed",
+    "version": "5.3.0",
+    "hash": "sha256-K/aWN3NDNkfIxBvxcr8+4AJ/bVBZ2LWC2ef9L5Qq174="
+  }
+]
diff --git a/pkgs/by-name/az/azure-pipelines-agent/package.nix b/pkgs/by-name/az/azure-pipelines-agent/package.nix
new file mode 100644
index 000000000000..2222dbe995d4
--- /dev/null
+++ b/pkgs/by-name/az/azure-pipelines-agent/package.nix
@@ -0,0 +1,326 @@
+{
+  bash,
+  buildDotnetModule,
+  coreutils,
+  darwin,
+  dotnetCorePackages,
+  fetchFromGitHub,
+  gitMinimal,
+  glibc,
+  glibcLocales,
+  icu,
+  krb5,
+  lib,
+  nodejs_24,
+  openssl,
+  stdenv,
+  which,
+  zlib,
+}:
+buildDotnetModule (finalAttrs: {
+  pname = "azure-pipelines-agent";
+  version = "4.272.0";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "azure-pipelines-agent";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W9K3KkxM63SxKqqma6LVLEW74msz5nRGV8pn+I0Mkug=";
+    leaveDotGit = true;
+    postFetch = ''
+      git -C $out rev-parse --short HEAD > $out/.git-revision
+      rm -rf $out/.git
+    '';
+  };
+  env = {
+    DOTNET_SYSTEM_GLOBALIZATION_INVARIANT = isNull glibcLocales;
+  }
+  // lib.optionalAttrs (!(isNull glibcLocales)) {
+    LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
+  };
+
+  patches = [
+    ./patches/dont-install-service.patch
+    ./patches/env-sh-use-runner-root.patch
+    ./patches/fix-logging-cs-create-folder.patch
+    ./patches/host-context-dirs.patch
+    ./patches/no-wrap-libicu.patch
+    ./patches/use-get-directory-for-diag.patch
+    ./patches/fix-license-dir.patch
+  ];
+
+  preConfigure = ''
+    # Generate src/Microsoft.VisualStudio.Services.Agent/BuildConstants.cs
+    dotnet msbuild \
+      -t:GenerateConstant \
+      -p:ContinuousIntegrationBuild=true \
+      -p:Deterministic=true \
+      -p:PackageRuntime="${dotnetCorePackages.systemToDotnetRid stdenv.hostPlatform.system}" \
+        -p:AgentVersion="${finalAttrs.version}" \
+      src/dir.proj
+  '';
+
+  nativeBuildInputs = [
+    which
+    gitMinimal
+    openssl
+    krb5
+    icu
+    zlib
+    coreutils
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    darwin.autoSignDarwinBinariesHook
+  ];
+
+  buildInputs = [
+    (lib.getLib stdenv.cc.cc)
+    bash
+  ];
+
+  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  dotnet-runtime = dotnetCorePackages.runtime_8_0;
+
+  dotnetFlags = [
+    "-p:PackageRuntime=${dotnetCorePackages.systemToDotnetRid stdenv.hostPlatform.system}"
+    "-p:TargetFramework=net8.0"
+  ];
+
+  dotnetTestFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "-p:SelfContained=false"
+    "-p:UseAppHost=false"
+  ];
+
+  projectFile = [
+    "src/Agent.Sdk/Agent.Sdk.csproj"
+    "src/Agent.Listener/Agent.Listener.csproj"
+    "src/Microsoft.VisualStudio.Services.Agent/Microsoft.VisualStudio.Services.Agent.csproj"
+    "src/Agent.Worker/Agent.Worker.csproj"
+    "src/Agent.PluginHost/Agent.PluginHost.csproj"
+    "src/Agent.Plugins/Agent.Plugins.csproj"
+  ];
+  nugetDeps = ./deps.json;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  preCheck = ''
+    mkdir -p _layout/externals
+    ln -s ${nodejs_24} _layout/externals/node24
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export DYLD_LIBRARY_PATH="${finalAttrs.dotnet-sdk.icu}/lib''${DYLD_LIBRARY_PATH:+:$DYLD_LIBRARY_PATH}"
+  ''
+  + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+    echo "Signing freshly-built binaries so the darwin-aarch64 kernel will let them run..."
+    signDarwinBinariesIn src
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    mkdir -p $out/lib/${finalAttrs.pname}/en-US
+
+    install -m755 src/Misc/layoutbin/AgentService.js          $out/lib/${finalAttrs.pname}
+    install -m755 src/Misc/layoutbin/en-US/strings.json       $out/lib/${finalAttrs.pname}/en-US
+    install -m755 src/Misc/layoutbin/runsvc.sh                $out/lib/${finalAttrs.pname}
+    install -m755 src/Misc/layoutroot/config.sh               $out/lib/${finalAttrs.pname}
+    install -m755 src/Misc/layoutroot/env.sh                  $out/lib/${finalAttrs.pname}
+    install -m755 src/Misc/layoutroot/license.html            $out/lib/${finalAttrs.pname}
+    install -m755 src/Misc/layoutroot/reauth.sh               $out/lib/${finalAttrs.pname}
+    install -m755 src/Misc/layoutroot/run.sh                  $out/lib/${finalAttrs.pname}
+
+    # env.sh is patched to not require any wrapping
+    ln -sr "$out/lib/${finalAttrs.pname}/env.sh" "$out/bin/"
+
+    substituteInPlace $out/lib/${finalAttrs.pname}/config.sh \
+      --replace-fail './bin/Agent.Listener' "$out/bin/Agent.Listener"
+
+    substituteInPlace $out/lib/${finalAttrs.pname}/run.sh \
+      --replace-fail '"$DIR"/bin/' '"$DIR"/'
+
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace $out/lib/${finalAttrs.pname}/config.sh \
+      --replace-fail 'command -v ldd' 'command -v ${glibc.bin}/bin/ldd' \
+      --replace-fail 'ldd ./bin' '${glibc.bin}/bin/ldd ${finalAttrs.dotnet-runtime}/share/dotnet/shared/Microsoft.NETCore.App/${finalAttrs.dotnet-runtime.version}/' \
+      --replace-fail '/sbin/ldconfig' '${glibc.bin}/bin/ldconfig'
+  ''
+  + ''
+
+    # Make paths absolute
+    substituteInPlace $out/lib/${finalAttrs.pname}/runsvc.sh \
+      --replace-fail './externals' "$out/lib/externals" \
+      --replace-fail './bin/AgentService.js' "$out/lib/${finalAttrs.pname}/AgentService.js"
+
+    # The upstream package includes Node and expects it at the path
+    # externals/node$version. As opposed to the official releases, we don't
+    # link the Alpine Node flavors.
+    mkdir -p $out/lib/externals
+    ln -s ${nodejs_24} $out/lib/externals/node24
+
+    # Common wrapper args for executables
+    makeWrapperArgs+=(
+      --run 'export AGENT_ROOT="''${AGENT_ROOT:-"$HOME/.azure-agent"}"'
+      --run 'mkdir -p "$AGENT_ROOT"'
+      --chdir "$out"
+    )
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # On darwin LD_LIBRARY_PATH is ignored by dyld; the .NET runtime needs
+    # DYLD_LIBRARY_PATH to locate the ICU bundled with the dotnet SDK,
+    # otherwise it aborts at startup.
+    makeWrapperArgs+=(
+      --prefix DYLD_LIBRARY_PATH : ${finalAttrs.dotnet-sdk.icu}/lib
+    )
+  '';
+
+  executables = [
+    "Agent.Listener"
+    "Agent.PluginHost"
+    "Agent.Worker"
+    "config.sh"
+    "run.sh"
+    "runsvc.sh"
+  ];
+
+  doCheck = true;
+
+  # tests fail with sandboxing under darwin
+  __darwinAllowLocalNetworking = true;
+  __noChroot = stdenv.hostPlatform.isDarwin;
+
+  testProjectFile = [ "src/Test/Test.csproj" ];
+  disabledTests =
+    map (x: "Microsoft.VisualStudio.Services.Agent.Tests.${x}") [
+      "ConstantGenerationL0.ReleaseBuiltFromGitNotFromTarball"
+      "HostContextL0.LogFileChangedAccordingToEnvVariable"
+      "L0.Util.WindowsProcessUtilL0.Test_GetProcessList"
+      "L1.Worker.CheckoutL1Tests.NoCheckout"
+      "L1.Worker.ConditionsL1Tests.Conditions_Failed"
+      "L1.Worker.ConfigL1Tests.TrackingConfigsShouldBeConsistentAcrossMulticheckoutRuns"
+      "L1.Worker.ConfigL1Tests.TrackingConfigsShouldBeConsistentAcrossRuns"
+      "L1.Worker.ConfigL1Tests.TrackingConfigsShouldBeConsistentAcrossRunsWithDifferentCheckouts"
+      "L1.Worker.ContainerL1Tests.StepTarget_RestrictedMode"
+      "L1.Worker.CoreL1Tests.Input_HandlesTrailingSpace"
+      "L1.Worker.CoreL1Tests.Test_Base"
+      "L1.Worker.CoreL1Tests.Test_Base_Node20"
+      "L1.Worker.CorrelationL1Tests.CorrelationContext_EmptyStepName_StillHasValidCorrelation"
+      "L1.Worker.CorrelationL1Tests.CorrelationContext_InitializeAndFinalize_HaveUniqueCorrelations"
+      "L1.Worker.CorrelationL1Tests.CorrelationContext_JobWithVariables_CorrelationNotAffectedByVariables"
+      "L1.Worker.CorrelationL1Tests.CorrelationContext_LongRunningJob_CorrelationPersistsThroughout"
+      "L1.Worker.CorrelationL1Tests.CorrelationContext_MultipleSteps_EachStepHasUniqueCorrelation"
+      "L1.Worker.CorrelationL1Tests.CorrelationContext_PostJobSteps_HaveCorrelation"
+      "L1.Worker.CorrelationL1Tests.CorrelationContext_SingleStepJob_HasCorrelationInLogs"
+      "L1.Worker.CorrelationL1Tests.CorrelationContext_StepWithOutput_CorrelationInOutputLogs"
+      "L1.Worker.CorrelationL1Tests.CorrelationContext_TimelineRecords_ContainStepIdentifiers"
+      "L1.Worker.CorrelationL1Tests.CorrelationContext_WithCheckout_CheckoutStepHasCorrelation"
+      "L1.Worker.CorrelationL1Tests.CorrelationContext_WithoutEnhancedLogging_StillHasStepIds"
+      "L1.Worker.TimeoutLogFlushingL1Tests.TestTimeoutLogFlushingDisabled_JobTimesOutWithExpectedResult"
+      "L1.Worker.TimeoutLogFlushingL1Tests.TestTimeoutLogFlushingEnabled_JobCompletesSuccessfully"
+      "L1.Worker.TimeoutLogFlushingL1Tests.TestTimeoutLogFlushingEnabled_JobTimesOutWithExpectedResult"
+      "L1.Worker.TimeoutLogFlushingL1Tests.TestTimeoutLogFlushingEnvironmentVariableValues_HandlesVariousInputs"
+      "L1.Worker.TimeoutLogFlushingL1Tests.TestTimeoutLogFlushingNotSet_DefaultsToDisabled"
+      "L1.Worker.TimeoutLogFlushingL1Tests.TestTimeoutLogFlushingWithSingleStep_CompletesSuccessfully"
+      "L1.Worker.VariableL1Tests.SetVariable_ReadVariable"
+      "Listener.AgentAutoLogonTestL0.TestAutoLogonConfiguration"
+      "Listener.AgentAutoLogonTestL0.TestAutoLogonConfigurationForDifferentUser"
+      "Listener.AgentAutoLogonTestL0.TestAutoLogonConfigurationForDotAsDomainName"
+      "Listener.AgentAutoLogonTestL0.TestAutoLogonRunOnce"
+      "Listener.AgentAutoLogonTestL0.TestAutoLogonUnConfigure"
+      "Listener.AgentAutoLogonTestL0.TestAutoLogonUnConfigureForDifferentUser"
+      "Listener.Configuration.ArgumentValidatorTestsL0.WindowsLogonAccountValidator"
+      "Listener.Configuration.ConfigurationManagerL0.CanEnsureConfigure"
+      "Listener.Configuration.ConfigurationManagerL0.CanEnsureConfigureForDeploymentPool"
+      "Listener.Configuration.ConfigurationManagerL0.CanEnsureEnvironmentVMResourceConfigureVSTSScenario"
+      "Listener.Configuration.ConfigurationManagerL0.CanEnsureMachineGroupAgentConfigureOnPremScenario"
+      "Listener.Configuration.ConfigurationManagerL0.CanEnsureMachineGroupAgentConfigureVSTSScenario"
+      "Listener.Configuration.ConfigurationManagerL0.CanEnsureMachineGroupAgentConfigureVSTSScenarioWithTags"
+      "Listener.PagingLoggerL0.CalculateLineNumbers"
+      "Listener.PagingLoggerL0.CalculateLineNumbersWithGroupTag"
+      "Listener.PagingLoggerL0.CalculateLineNumbersWithUpperCaseGroupTag"
+      "Listener.PagingLoggerL0.CalculateLineNumbersWithoutCloseGroupTag"
+      "Listener.PagingLoggerL0.CalculateLineNumbersWithoutOpenGroupTag"
+      "Listener.PagingLoggerL0.ShipEmptyLog"
+      "Listener.PagingLoggerL0.WriteAndShipLog"
+      "LogPluginHost.LogPluginHostL0.LogPluginHost_RunMultiplePlugins"
+      "ProcessInvokerL0.OomScoreAdjIsInherited"
+      "Util.IOUtilL0.DeleteDirectory_DeleteTargetFileWithASymlink"
+      "Util.IOUtilL0.DeleteDirectory_DeletesDirectoryReparsePointChain"
+      "Util.IOUtilL0.DeleteDirectory_DeletesDirectoryReparsePointsBeforeDirectories"
+      "Util.IOUtilL0.DeleteDirectory_DeletesWithRetry_CancellationRequested"
+      "Util.IOUtilL0.DeleteDirectory_DeletesWithRetry_IOException"
+      "Util.IOUtilL0.DeleteDirectory_DoesNotFollowDirectoryReparsePoint"
+      "Util.IOUtilL0.DeleteDirectory_DoesNotFollowNestLevel1DirectoryReparsePoint"
+      "Util.IOUtilL0.DeleteDirectory_DoesNotFollowNestLevel2DirectoryReparsePoint"
+      "Util.IOUtilL0.DeleteFile_DeletesWithRetry_CancellationRequested"
+      "Util.IOUtilL0.DeleteFile_DeletesWithRetry_IOException"
+      "Util.IOUtilL0.GetRelativePathWindows"
+      "Util.IOUtilL0.ResolvePathWindows"
+      "Worker.Build.TrackingManagerL0.MarksTrackingConfigForGarbageCollection_Legacy"
+      "Worker.GitManagerL0.DownloadAsync"
+      "Worker.JobExtensionL0.JobExtensioBuildStepsList"
+      "Worker.JobExtensionL0.JobExtensioBuildStepsListMSI"
+      "Worker.JobExtensionL0.JobExtensionManagementScriptStep"
+      "Worker.JobExtensionL0.JobExtensionManagementScriptStepMSI"
+      "Worker.JobRunnerL0.ServerOMDirectoryVariableSetCorrectlyOnWindows"
+      "Worker.TfManagerL0.DownloadAsync_Retries"
+      "Worker.TfManagerL0.DownloadTfLegacyToolsAsync"
+    ]
+    ++ [
+      "Test.L0.Listener.Configuration.NativeWindowsServiceHelperL0.EnsureGetDefaultAdminServiceAccountShouldReturnLocalSystemAccount"
+      "Test.L0.Listener.Configuration.NativeWindowsServiceHelperL0.EnsureGetDefaultServiceAccountShouldReturnNetworkServiceAccount"
+      "Test.L0.Worker.Handlers.ProcessHandlerL0.ProcessHandlerV2_BasicExecution"
+      "Test.L0.Worker.Handlers.ProcessHandlerL0.ProcessHandlerV2_FileExecution"
+      "Test.L0.Worker.Handlers.ProcessHandlerL0.ProcessHandlerV2_Validation_passes"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin (
+      map (x: "Microsoft.VisualStudio.Services.Agent.Tests.${x}") [
+        "Worker.CodeCoverage.CoberturaSummaryReaderTests.VerifyCoberturaCoverageStatisticsForValidSummaryFile"
+        "Worker.TestResults.XUnitResultReaderTests.ReadResultsReturnsCorrectValues"
+        "ProcessInvokerL0.RedirectSTDINKeepStreamOpen"
+        "ProcessExtensionL0.SuccessReadProcessEnv"
+      ]
+    );
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    export AGENT_ROOT="$TMPDIR"
+
+    $out/bin/config.sh --help >/dev/null
+    $out/bin/Agent.Listener --help >/dev/null
+
+    agentVersion=$($out/bin/Agent.Listener --version)
+    if [[ "$agentVersion" != "${finalAttrs.version}" ]]; then
+      printf 'Unexpected version %s' "$agentVersion"
+      exit 1
+    fi
+
+    commit=$($out/bin/Agent.Listener --commit)
+    if [[ "$commit" != "$(git rev-parse HEAD)" ]]; then
+      printf 'Unexpected commit %s' "$commit"
+      exit 1
+    fi
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    description = "Self-hosted agent for Azure Pipelines";
+    longDescription = ''
+      The Azure Pipelines Agent is a self-hosted agent that you can use to run
+      jobs from Azure Pipelines. It connects to Azure DevOps Services or
+      Azure DevOps Server to receive and execute build and deployment jobs.
+    '';
+    homepage = "https://github.com/Microsoft/azure-pipelines-agent";
+    changelog = "https://github.com/microsoft/azure-pipelines-agent/releases/tag/v${finalAttrs.version}";
+    license = licenses.mit;
+    maintainers = with lib.maintainers; [
+      rudesome
+    ];
+    platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "azure-pipelines-agent";
+  };
+})
diff --git a/pkgs/by-name/az/azure-pipelines-agent/patches/dont-install-service.patch b/pkgs/by-name/az/azure-pipelines-agent/patches/dont-install-service.patch
new file mode 100644
index 000000000000..5ab64a88cd52
--- /dev/null
+++ b/pkgs/by-name/az/azure-pipelines-agent/patches/dont-install-service.patch
@@ -0,0 +1,23 @@
+diff --git a/src/Agent.Listener/Configuration/ConfigurationManager.cs b/src/Agent.Listener/Configuration/ConfigurationManager.cs
+index 45dcf280..9016102b 100644
+--- a/src/Agent.Listener/Configuration/ConfigurationManager.cs
++++ b/src/Agent.Listener/Configuration/ConfigurationManager.cs
+@@ -412,18 +412,6 @@ namespace Microsoft.VisualStudio.Services.Agent.Listener.Configuration
+                     //if you are adding code after this, keep that in mind
+                 }
+             }
+-            else if (PlatformUtil.RunningOnLinux)
+-            {
+-                // generate service config script for Linux
+-                var serviceControlManager = HostContext.GetService<ILinuxServiceControlManager>();
+-                serviceControlManager.GenerateScripts(agentSettings);
+-            }
+-            else if (PlatformUtil.RunningOnMacOS)
+-            {
+-                // generate service config script for macOS
+-                var serviceControlManager = HostContext.GetService<IMacOSServiceControlManager>();
+-                serviceControlManager.GenerateScripts(agentSettings);
+-            }
+ 
+             if(PlatformUtil.RunningOnWindows)
+             {
diff --git a/pkgs/by-name/az/azure-pipelines-agent/patches/env-sh-use-runner-root.patch b/pkgs/by-name/az/azure-pipelines-agent/patches/env-sh-use-runner-root.patch
new file mode 100644
index 000000000000..44f8bf86884b
--- /dev/null
+++ b/pkgs/by-name/az/azure-pipelines-agent/patches/env-sh-use-runner-root.patch
@@ -0,0 +1,64 @@
+diff --git a/src/Agent.Listener/Program.cs b/src/Agent.Listener/Program.cs
+index cd1c3cc9..b0000801 100644
+--- a/src/Agent.Listener/Program.cs
++++ b/src/Agent.Listener/Program.cs
+@@ -114,7 +114,9 @@ namespace Microsoft.VisualStudio.Services.Agent.Listener
+                 }
+ 
+                 // Add environment variables from .env file
+-                string envFile = Path.Combine(context.GetDirectory(WellKnownDirectory.Root), ".env");
++                var binDir = Path.Combine(context.GetDirectory(WellKnownDirectory.Root));
++                var rootDir = Environment.GetEnvironmentVariable("AGENT_ROOT") ?? new DirectoryInfo(binDir).Parent.FullName;
++                string envFile = Path.Combine(rootDir, ".env");
+                 if (File.Exists(envFile))
+                 {
+                     var envContents = File.ReadAllLines(envFile);
+diff --git a/src/Misc/layoutbin/runsvc.sh b/src/Misc/layoutbin/runsvc.sh
+index 09d6028e..266d3a11 100755
+--- a/src/Misc/layoutbin/runsvc.sh
++++ b/src/Misc/layoutbin/runsvc.sh
+@@ -4,9 +4,9 @@
+ # for more info on how to propagate SIGTERM to a child process see: http://veithen.github.io/2014/11/16/sigterm-propagation.html
+ trap 'kill -INT $PID' TERM INT
+ 
+-if [ -f ".path" ]; then
++if [ -f "${AGENT_ROOT:-"."}/.path" ]; then
+     # configure
+-    export PATH=`cat .path`
++    export PATH=`cat "${AGENT_ROOT:-"."}/.path"`
+     echo ".path=${PATH}"
+ fi
+ 
+diff --git a/src/Misc/layoutroot/env.sh b/src/Misc/layoutroot/env.sh
+index 6710a5a3..14eed362 100755
+--- a/src/Misc/layoutroot/env.sh
++++ b/src/Misc/layoutroot/env.sh
+@@ -19,10 +19,10 @@ varCheckList=(
+ 
+ envContents=""
+ 
+-if [ -f ".env" ]; then
+-    envContents=`cat .env`
++if [ -f "${AGENT_ROOT:-"."}/.env" ]; then
++    envContents=`cat "${AGENT_ROOT:-"."}/.env"`
+ else
+-    touch .env
++    touch "${AGENT_ROOT:-"."}/.env"
+ fi
+ 
+ function writeVar()
+@@ -32,12 +32,12 @@ function writeVar()
+     if test "${envContents#*$checkDelim}" = "$envContents"
+     then
+         if [ ! -z "${!checkVar}" ]; then
+-            echo "${checkVar}=${!checkVar}">>.env
++            echo "${checkVar}=${!checkVar}">>"${AGENT_ROOT:-"."}/.env"
+         fi
+     fi
+ }
+ 
+-echo $PATH>.path
++echo $PATH>"${AGENT_ROOT:-"."}/.path"
+ 
+ for var_name in ${varCheckList[@]}
+ do
diff --git a/pkgs/by-name/az/azure-pipelines-agent/patches/fix-license-dir.patch b/pkgs/by-name/az/azure-pipelines-agent/patches/fix-license-dir.patch
new file mode 100644
index 000000000000..64f89f062f4d
--- /dev/null
+++ b/pkgs/by-name/az/azure-pipelines-agent/patches/fix-license-dir.patch
@@ -0,0 +1,13 @@
+diff --git a/src/Agent.Listener/Configuration/ConfigurationManager.cs b/src/Agent.Listener/Configuration/ConfigurationManager.cs
+index 45dcf280..04a2bdd7 100644
+--- a/src/Agent.Listener/Configuration/ConfigurationManager.cs
++++ b/src/Agent.Listener/Configuration/ConfigurationManager.cs
+@@ -113,7 +113,7 @@ namespace Microsoft.VisualStudio.Services.Agent.Listener.Configuration
+                     WriteSection(StringUtil.Loc("EulasSectionHeader"));
+ 
+                     // Verify the EULA exists on disk in the expected location.
+-                    string eulaFile = Path.Combine(HostContext.GetDirectory(WellKnownDirectory.Root), "license.html");
++                    string eulaFile = Path.Combine(HostContext.GetDirectory(WellKnownDirectory.Bin), "license.html");
+                     ArgUtil.File(eulaFile, nameof(eulaFile));
+ 
+                     // Write elaborate verbiage about the TEE EULA.
diff --git a/pkgs/by-name/az/azure-pipelines-agent/patches/fix-logging-cs-create-folder.patch b/pkgs/by-name/az/azure-pipelines-agent/patches/fix-logging-cs-create-folder.patch
new file mode 100644
index 000000000000..ff711d05054f
--- /dev/null
+++ b/pkgs/by-name/az/azure-pipelines-agent/patches/fix-logging-cs-create-folder.patch
@@ -0,0 +1,13 @@
+diff --git a/src/Microsoft.VisualStudio.Services.Agent/Logging.cs b/src/Microsoft.VisualStudio.Services.Agent/Logging.cs
+index 12d78ef8..dd9a07f8 100644
+--- a/src/Microsoft.VisualStudio.Services.Agent/Logging.cs
++++ b/src/Microsoft.VisualStudio.Services.Agent/Logging.cs
+@@ -48,7 +48,7 @@ namespace Microsoft.VisualStudio.Services.Agent
+             base.Initialize(hostContext);
+             _totalLines = 0;
+             _pageId = Guid.NewGuid().ToString();
+-            _pagesFolder = Path.Combine(hostContext.GetDiagDirectory(), PagingFolder);
++            _pagesFolder = Path.Combine(hostContext.GetDirectory(WellKnownDirectory.Diag), PagingFolder);
+             _jobServerQueue = HostContext.GetService<IJobServerQueue>();
+             Directory.CreateDirectory(_pagesFolder);
+         }
diff --git a/pkgs/by-name/az/azure-pipelines-agent/patches/host-context-dirs.patch b/pkgs/by-name/az/azure-pipelines-agent/patches/host-context-dirs.patch
new file mode 100644
index 000000000000..3ed98c32cf42
--- /dev/null
+++ b/pkgs/by-name/az/azure-pipelines-agent/patches/host-context-dirs.patch
@@ -0,0 +1,42 @@
+diff --git a/src/Microsoft.VisualStudio.Services.Agent/HostContext.cs b/src/Microsoft.VisualStudio.Services.Agent/HostContext.cs
+index 2753f3a8..91f26b74 100644
+--- a/src/Microsoft.VisualStudio.Services.Agent/HostContext.cs
++++ b/src/Microsoft.VisualStudio.Services.Agent/HostContext.cs
+@@ -217,7 +217,7 @@ namespace Microsoft.VisualStudio.Services.Agent
+
+                 case WellKnownDirectory.Externals:
+                     path = Path.Combine(
+-                        GetDirectory(WellKnownDirectory.Root),
++                        new DirectoryInfo(GetDirectory(WellKnownDirectory.Bin)).Parent.FullName,
+                         Constants.Path.ExternalsDirectory);
+                     break;
+
+@@ -234,7 +234,8 @@ namespace Microsoft.VisualStudio.Services.Agent
+                     break;
+
+                 case WellKnownDirectory.Root:
+-                    path = new DirectoryInfo(GetDirectory(WellKnownDirectory.Bin)).Parent.FullName;
++                    path = Environment.GetEnvironmentVariable("AGENT_ROOT")
++                                 ?? new DirectoryInfo(GetDirectory(WellKnownDirectory.Bin)).Parent.FullName;
+                     break;
+
+                 case WellKnownDirectory.ServerOM:
+
+@@ -367,14 +368,9 @@ namespace Microsoft.VisualStudio.Services.Agent
+
+         private string GetDiagOrDefault(string diagFolder)
+         {
+-            if (!string.IsNullOrEmpty(diagFolder))
+-            {
+-                return diagFolder;
+-            }
+-
+-            return Path.Combine(
+-                new DirectoryInfo(Path.GetDirectoryName(Assembly.GetEntryAssembly().Location)).Parent.FullName,
+-                Constants.Path.DiagDirectory);
++            if (!string.IsNullOrEmpty(diagFolder))
++                return diagFolder;
++            return GetDirectory(WellKnownDirectory.Diag);
+         }
+
+         public string GetConfigFile(WellKnownConfigFile configFile)
diff --git a/pkgs/by-name/az/azure-pipelines-agent/patches/no-wrap-libicu.patch b/pkgs/by-name/az/azure-pipelines-agent/patches/no-wrap-libicu.patch
new file mode 100644
index 000000000000..a5eed22a97b9
--- /dev/null
+++ b/pkgs/by-name/az/azure-pipelines-agent/patches/no-wrap-libicu.patch
@@ -0,0 +1,13 @@
+diff --git a/src/Misc/layoutroot/config.sh b/src/Misc/layoutroot/config.sh
+index d65c925f..e666ef78 100755
+--- a/src/Misc/layoutroot/config.sh
++++ b/src/Misc/layoutroot/config.sh
+@@ -63,7 +63,7 @@ if [[ "$(uname)" == "Linux" ]]; then
+         fi
+ 
+         libpath="${LD_LIBRARY_PATH:-}"
+-        $LDCONFIG -NXv "${libpath//:/}" 2>&1 | grep libicu >/dev/null 2>&1
++        echo libicu 2>&1 | grep libicu >/dev/null 2>&1
+         if [ $? -ne 0 ]; then
+             echo "libicu's dependencies missing for .NET 6"
+             echo "Execute ./bin/installdependencies.sh to install any missing dependencies."
diff --git a/pkgs/by-name/az/azure-pipelines-agent/patches/use-get-directory-for-diag.patch b/pkgs/by-name/az/azure-pipelines-agent/patches/use-get-directory-for-diag.patch
new file mode 100644
index 000000000000..d44237cd2bfb
--- /dev/null
+++ b/pkgs/by-name/az/azure-pipelines-agent/patches/use-get-directory-for-diag.patch
@@ -0,0 +1,60 @@
+diff --git a/src/Microsoft.VisualStudio.Services.Agent/Constants.cs b/src/Microsoft.VisualStudio.Services.Agent/Constants.cs
+index ce764ed8..b07eae86 100644
+--- a/src/Microsoft.VisualStudio.Services.Agent/Constants.cs
++++ b/src/Microsoft.VisualStudio.Services.Agent/Constants.cs
+@@ -10,6 +10,7 @@ namespace Microsoft.VisualStudio.Services.Agent
+     public enum WellKnownDirectory
+     {
+         Bin,
++        Diag,
+         Externals,
+         LegacyPSHost,
+         Root,
+@@ -269,6 +270,7 @@ namespace Microsoft.VisualStudio.Services.Agent
+             {
+                 public static readonly string ArtifactsDirectory = "a";
+                 public static readonly string BinariesDirectory = "b";
++                public static readonly string DiagDirectory = "_diag";
+                 public static readonly string GarbageCollectionDirectory = "GC";
+                 public static readonly string LegacyArtifactsDirectory = "artifacts";
+                 public static readonly string LegacyStagingDirectory = "staging";
+diff --git a/src/Microsoft.VisualStudio.Services.Agent/HostContext.cs b/src/Microsoft.VisualStudio.Services.Agent/HostContext.cs
+index a3d59b2a..78c4e9a2 100644
+--- a/src/Microsoft.VisualStudio.Services.Agent/HostContext.cs
++++ b/src/Microsoft.VisualStudio.Services.Agent/HostContext.cs
+@@ -133,7 +133,9 @@ namespace Microsoft.VisualStudio.Services.Agent
+                 }
+
+                 // this should give us _diag folder under agent root directory as default value for diagLogDirctory
+-                string diagLogPath = GetDiagDirectory(_hostType);
++                #pragma warning disable CA2214
++                string diagLogPath = GetDirectory(WellKnownDirectory.Diag);
++                #pragma warning restore CA2214
+                 _traceManager = new TraceManager(new HostTraceListener(diagLogPath, hostType.ToString(), logPageSize, logRetentionDays), this.SecretMasker, this, hostType);
+                 // Make the trace manager available via the service locator.
+                 _serviceInstances.TryAdd(typeof(ITraceManager), _traceManager);
+@@ -231,6 +233,12 @@ namespace Microsoft.VisualStudio.Services.Agent
+                     path = Path.GetDirectoryName(Assembly.GetEntryAssembly().Location);
+                     break;
+
++                case WellKnownDirectory.Diag:
++                    path = Path.Combine(
++                        GetDirectory(WellKnownDirectory.Root),
++                        Constants.Path.DiagDirectory);
++                    break;
++
+                 case WellKnownDirectory.Externals:
+                     path = Path.Combine(
+                         GetDirectory(WellKnownDirectory.Root),
+@@ -337,7 +345,11 @@ namespace Microsoft.VisualStudio.Services.Agent
+                     throw new NotSupportedException($"Unexpected well known directory: '{directory}'");
+             }
+
+-            _trace.Info($"Well known directory '{directory}': '{path}'");
++            // only log if we've already set up _trace
++            if (_trace != null)
++            {
++                _trace.Info($"Well known directory '{directory}': '{path}'");
++            }
+             return path;
+         }
diff --git a/pkgs/by-name/az/azure-pipelines-agent/update.sh b/pkgs/by-name/az/azure-pipelines-agent/update.sh
new file mode 100644
index 000000000000..bd18cdd64959
--- /dev/null
+++ b/pkgs/by-name/az/azure-pipelines-agent/update.sh
@@ -0,0 +1,18 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -I nixpkgs=./. -i bash -p coreutils common-updater-scripts jq curl
+
+set -euo pipefail
+
+currentVersion="$(nix --extra-experimental-features nix-command eval -f . azure-pipelines-agent.version --raw)"
+latestVersion="$(curl -s -H "Accept: application/vnd.github.v3+json" \
+  ${GITHUB_TOKEN:+ -H "Authorization: bearer $GITHUB_TOKEN"} \
+  "https://api.github.com/repos/microsoft/azure-pipelines-agent/releases/latest" | jq -r ".tag_name")"
+latestVersion="${latestVersion#v}" # v4.272.0 -> 4.272.0
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+  echo "azure-pipelines-agent is already up to date: $currentVersion"
+  exit
+fi
+
+update-source-version azure-pipelines-agent "$latestVersion"
+$(nix-build -A azure-pipelines-agent.fetch-deps --no-out-link)
