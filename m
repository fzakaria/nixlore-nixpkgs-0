From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] whisparr_2: 2.0.0.2151 -> 2.2.0-develop.404, build from source
Date: Fri, 30 Oct 2026 01:32:26 +0000
Message-ID: <580770.patch.3b358fb261ba@nixpkgs.nixlore.dev>
In-Reply-To: <580770@nixpkgs.nixlore.dev>
References: <580770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580770/commits/3b358fb261ba7b01b3eaec682e2512e4e29f0629
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr_2/deps.json   | 692 +++++++++++++++++++++++++
 pkgs/by-name/wh/whisparr_2/package.nix | 232 ++++++---
 pkgs/by-name/wh/whisparr_2/update.sh   |  55 --
 3 files changed, 858 insertions(+), 121 deletions(-)
 create mode 100644 pkgs/by-name/wh/whisparr_2/deps.json
 delete mode 100755 pkgs/by-name/wh/whisparr_2/update.sh

diff --git a/pkgs/by-name/wh/whisparr_2/deps.json b/pkgs/by-name/wh/whisparr_2/deps.json
new file mode 100644
index 000000000000..b7ffc3c7be92
--- /dev/null
+++ b/pkgs/by-name/wh/whisparr_2/deps.json
@@ -0,0 +1,692 @@
+[
+  {
+    "pname": "BouncyCastle.Cryptography",
+    "version": "2.6.2",
+    "hash": "sha256-Yjk2+x/RcVeccGOQOQcRKCiYzyx1mlFnhS5auCII+Ms="
+  },
+  {
+    "pname": "Castle.Core",
+    "version": "5.1.1",
+    "hash": "sha256-oVkQB+ON7S6Q27OhXrTLaxTL0kWB58HZaFFuiw4iTrE="
+  },
+  {
+    "pname": "coverlet.collector",
+    "version": "10.0.1",
+    "hash": "sha256-6nZ5qWvy1SPYM9SfYbZEdGGrErdnOPluZXgJJ/hiarw="
+  },
+  {
+    "pname": "Dapper",
+    "version": "2.1.79",
+    "hash": "sha256-QIGZ+vlnwhSl+nnVZ//s3uwFh/vKJ5kDpgGkmpMjhmw="
+  },
+  {
+    "pname": "Diacritical.Net",
+    "version": "1.0.5",
+    "hash": "sha256-b1Y7b/knhNqeqdySUMDZZjC2HHoyihZ/WpOa0tOlgE8="
+  },
+  {
+    "pname": "DryIoc.dll",
+    "version": "5.4.0",
+    "hash": "sha256-kZGsNpXi/YiyhhcBQcqYQywoMDUdWfZR/oopCnmXg+g="
+  },
+  {
+    "pname": "DryIoc.dll",
+    "version": "5.4.3",
+    "hash": "sha256-qk3sUiiQu4TxdkG4Ise8Sn5h3kV5p6w6t9wMw5dSc94="
+  },
+  {
+    "pname": "DryIoc.Microsoft.DependencyInjection",
+    "version": "6.2.0",
+    "hash": "sha256-C06B0tj3qFkVVGL0kSflf88As4t9TRaw/++N05Zaz0c="
+  },
+  {
+    "pname": "Dynamitey",
+    "version": "3.0.3",
+    "hash": "sha256-69DyYSGu1sjpr8DupZWEiwcVmW9vT197c00vQ7H9k1s="
+  },
+  {
+    "pname": "Equ",
+    "version": "2.3.0",
+    "hash": "sha256-LMGRC1Pq6RdiPnyBEjDP1yA7gesHxrXPXa353pGGlqw="
+  },
+  {
+    "pname": "FluentAssertions",
+    "version": "7.2.2",
+    "hash": "sha256-FI9qH9n0Qu8XpevIQghgMOO82VZSz9FjgnMIvymJPAI="
+  },
+  {
+    "pname": "FluentMigrator",
+    "version": "8.0.1",
+    "hash": "sha256-IAqdAcp/FAjUjS2r4pirA2XXYLUy2I/kMgh0OYNYlHA="
+  },
+  {
+    "pname": "FluentMigrator.Abstractions",
+    "version": "8.0.1",
+    "hash": "sha256-kAHzRxpA3GDIE8gcKcXc0Jge2rCFwN3/fjvmfcVp/ME="
+  },
+  {
+    "pname": "FluentMigrator.Extensions.Postgres",
+    "version": "8.0.1",
+    "hash": "sha256-2g9vho7pUjhBgfbLVm5lH4ia5eiPv7aSf4doXNykvYA="
+  },
+  {
+    "pname": "FluentMigrator.Runner.Core",
+    "version": "8.0.1",
+    "hash": "sha256-HtfFs4DmBEQ6UwO9vpIBF6aIIMV0bhKeVxHwxJiXFVg="
+  },
+  {
+    "pname": "FluentMigrator.Runner.Postgres",
+    "version": "8.0.1",
+    "hash": "sha256-DeSh5oVctc630THSBzcZ7Wm75fO2wZBv1kWY74DexJI="
+  },
+  {
+    "pname": "FluentMigrator.Runner.SQLite",
+    "version": "8.0.1",
+    "hash": "sha256-2yNkogf85PFW23l8FNgnGqplRL2GkpFW1aMchsZiLs8="
+  },
+  {
+    "pname": "FluentValidation",
+    "version": "9.5.4",
+    "hash": "sha256-htL8KbjBt2rn+y+nUIc4lVBypWksQ+hsROxMBDzi5IU="
+  },
+  {
+    "pname": "GitHubActionsTestLogger",
+    "version": "3.0.5",
+    "hash": "sha256-iXDlSqdeFKspZn1vU5z3aL2EmDVkp5YE8SWg/ukP1BI="
+  },
+  {
+    "pname": "Ical.Net",
+    "version": "5.2.3",
+    "hash": "sha256-i8HydlP8ayCtCU7yKG6eYQsW+TUVijHIT99R0iuBMoY="
+  },
+  {
+    "pname": "ImpromptuInterface",
+    "version": "8.0.6",
+    "hash": "sha256-u0J8n7ShZX+lk5aX9copjwgym5TtglRGT7QtPdZeHeA="
+  },
+  {
+    "pname": "Instances",
+    "version": "3.0.2",
+    "hash": "sha256-o1Jwb3hyj9DcUHBRIGiWmo/b3m28h10bh9KfvjC9Gi4="
+  },
+  {
+    "pname": "IPAddressRange",
+    "version": "6.3.0",
+    "hash": "sha256-RM3Bm07HzaKAMY64JiuJ2xCT399Bhj/Asyv1+o3kdNo="
+  },
+  {
+    "pname": "Lib.Harmony",
+    "version": "2.4.2",
+    "hash": "sha256-1kWS5TCQRkVZ/OSGEsnKfI3HMROEE3a3qjRV9G/F1Xk="
+  },
+  {
+    "pname": "MailKit",
+    "version": "4.17.0",
+    "hash": "sha256-LGruedMrHrI0AXHcXOFxsYP2awwPbrC9Q41AeQk4+9U="
+  },
+  {
+    "pname": "Microsoft.ApplicationInsights",
+    "version": "2.23.0",
+    "hash": "sha256-5sf3bg7CZZjHseK+F3foOchEhmVeioePxMZVvS6Rjb0="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.Authentication.OpenIdConnect",
+    "version": "10.0.1",
+    "hash": "sha256-fMLVW4xy3tU2pXbd/hX/JxxCRO02eGEuccc7uv9r+UE="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.Cryptography.Internal",
+    "version": "10.0.12",
+    "hash": "sha256-WSFstbeELJFeoVMxTNYi7faPwIyNeMLI7utVD52OEtY="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.Cryptography.KeyDerivation",
+    "version": "10.0.12",
+    "hash": "sha256-VR2kt+SCqiYQSEX1pB1SUFyFDC6AJ7aqBolhc9uln28="
+  },
+  {
+    "pname": "Microsoft.CodeCoverage",
+    "version": "17.10.0",
+    "hash": "sha256-yQFwqVChRtIRpbtkJr92JH2i+O7xn91NGbYgnKs8G2g="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration",
+    "version": "10.0.12",
+    "hash": "sha256-0G3p03buPSiw/sZFs5aZOj63sE+8HvcJFlSgjZ4ecss="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Abstractions",
+    "version": "10.0.12",
+    "hash": "sha256-9zl98oXLKjTIimkpcQwLjthJEzguKucI9zQGC8CRzlE="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Abstractions",
+    "version": "8.0.0",
+    "hash": "sha256-4eBpDkf7MJozTZnOwQvwcfgRKQGcNXe0K/kF+h5Rl8o="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Binder",
+    "version": "10.0.12",
+    "hash": "sha256-/iZ7EyG34YMYPtMEIHG8r1460kSoPh0n+wVQcTZ+ukg="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.CommandLine",
+    "version": "10.0.12",
+    "hash": "sha256-Y4o1e1yV/HVmXeNmQf221b6BNS0SBbUPuDB8I6ftCao="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.EnvironmentVariables",
+    "version": "10.0.12",
+    "hash": "sha256-t4k1bWPz1TNDBIezECIr9euJhpwo56e7ocntqvEgnWY="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.FileExtensions",
+    "version": "10.0.12",
+    "hash": "sha256-AQiYz1cpnJ47GVDbDKeYtVO7dTJzyEbQCNPgyfJfPxI="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Json",
+    "version": "10.0.12",
+    "hash": "sha256-RRbUwsuXO6+THgQUv52HSX1Hdb2VDq+9ULcwo8EjP58="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.UserSecrets",
+    "version": "10.0.12",
+    "hash": "sha256-8ZBoftqrd8yn2C/QhlWGLduMsLsXqUYGbzHurAOzn/g="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection",
+    "version": "10.0.12",
+    "hash": "sha256-uXnGMBkfbEi1SMrYZtgiSg7Q5ue+CrqH9FS1dZe2N3k="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection",
+    "version": "8.0.0",
+    "hash": "sha256-+qIDR8hRzreCHNEDtUcPfVHQdurzWPo/mqviCH78+EQ="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "10.0.12",
+    "hash": "sha256-RmT6sKxLVriTUzP1nunngByKuW3nxXyztuuBkqWmHFU="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "7.0.0",
+    "hash": "sha256-55lsa2QdX1CJn1TpW1vTnkvbGXKCeE9P0O6AkW49LaA="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyModel",
+    "version": "8.0.2",
+    "hash": "sha256-PyuO/MyCR9JtYqpA1l/nXGh+WLKCq34QuAXN9qNza9Q="
+  },
+  {
+    "pname": "Microsoft.Extensions.Diagnostics",
+    "version": "10.0.12",
+    "hash": "sha256-btuSRqd5BqC7kbtjF1xPcM33tJMo086q5ubEx7rPieo="
+  },
+  {
+    "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
+    "version": "10.0.12",
+    "hash": "sha256-Xs4eZg4/cHyy2L2hkDKUBkNLX6q0XV7m6o5RyTx0TsA="
+  },
+  {
+    "pname": "Microsoft.Extensions.FileProviders.Abstractions",
+    "version": "10.0.12",
+    "hash": "sha256-SdrSOBqY5kT2i3ERBvBsAdtix/w7Sx55eZuncNDU2ec="
+  },
+  {
+    "pname": "Microsoft.Extensions.FileProviders.Physical",
+    "version": "10.0.12",
+    "hash": "sha256-Sm/99FQfb/JhL7T46yAb95W0czbMnfSI7YzzSZ5ORpQ="
+  },
+  {
+    "pname": "Microsoft.Extensions.FileSystemGlobbing",
+    "version": "10.0.12",
+    "hash": "sha256-hjDYh4eYvqRTCCja+jpOyGi1KABMlerzcQKyq5WVbUo="
+  },
+  {
+    "pname": "Microsoft.Extensions.Hosting",
+    "version": "10.0.12",
+    "hash": "sha256-yECv5xCuSlbtGb8uR9zKjCS5bkNMi2NELdPncstWR2c="
+  },
+  {
+    "pname": "Microsoft.Extensions.Hosting.Abstractions",
+    "version": "10.0.12",
+    "hash": "sha256-U1NU8kwyMSLtu8OgkPfADiAe/7iKsQ2wQ+U3ogI9pw8="
+  },
+  {
+    "pname": "Microsoft.Extensions.Hosting.WindowsServices",
+    "version": "10.0.12",
+    "hash": "sha256-YOdT8Ul5yOsNkTvp3bbRbd9KdOerNUi4kEvfRvMvd/I="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging",
+    "version": "10.0.12",
+    "hash": "sha256-U5kZ3JCVbSc6xn0k6Zrn2SqJOEi279NowdDmHlvJVak="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging",
+    "version": "8.0.0",
+    "hash": "sha256-Meh0Z0X7KyOEG4l0RWBcuHHihcABcvCyfUXgasmQ91o="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "10.0.0",
+    "hash": "sha256-BnhgGZc01HwTSxogavq7Ueq4V7iMA3wPnbfRwQ4RhGk="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "10.0.12",
+    "hash": "sha256-NOqqYK+2HtPYbi4maergxpDQ4jfopwZrpb20WjhnCec="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "8.0.0",
+    "hash": "sha256-Jmddjeg8U5S+iBTwRlVAVLeIHxc4yrrNgqVMOB7EjM4="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Configuration",
+    "version": "10.0.12",
+    "hash": "sha256-QbiVtw+lIf4tPYw1aUPy0kMllNxbeN7hYBznmsQLm7c="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Console",
+    "version": "10.0.12",
+    "hash": "sha256-Ix5q1mbOdF4O1K/yYUNnVGG8/WcivzxbyiRXt+GsuoM="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Debug",
+    "version": "10.0.12",
+    "hash": "sha256-Gfu/6ZWGUCpdBQQ7OnxrbntrzM2UeIxyHcV2nlBBE1Q="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.EventLog",
+    "version": "10.0.12",
+    "hash": "sha256-hWcTNo8B3vkXCdvuAZ6wY0hSpbvWRXGY2WBlP1SHW7E="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.EventSource",
+    "version": "10.0.12",
+    "hash": "sha256-7paeFDSfTQmwaDmzsOcJ/qOOiBhmCcKTA8M0Sj69YOQ="
+  },
+  {
+    "pname": "Microsoft.Extensions.Options",
+    "version": "10.0.12",
+    "hash": "sha256-7skJFvEdhOpB6UK1nL+C8eMnJth+mb5+4rJCTjFXD/c="
+  },
+  {
+    "pname": "Microsoft.Extensions.Options",
+    "version": "8.0.0",
+    "hash": "sha256-n2m4JSegQKUTlOsKLZUUHHKMq926eJ0w9N9G+I3FoFw="
+  },
+  {
+    "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
+    "version": "10.0.12",
+    "hash": "sha256-ccu5s7F57lHVQWs7hgLXEJvfxhrnQcDDkD/klZ4u1+E="
+  },
+  {
+    "pname": "Microsoft.Extensions.Primitives",
+    "version": "10.0.12",
+    "hash": "sha256-l+50Kv4MsGNFWCYvklzBErWILQnbjRaVdeVZAx2mOSI="
+  },
+  {
+    "pname": "Microsoft.Extensions.Primitives",
+    "version": "5.0.1",
+    "hash": "sha256-e4uoLnUSmON4If9qJh78+4z14IzW9qCu5YkqLdQqWQU="
+  },
+  {
+    "pname": "Microsoft.Extensions.Primitives",
+    "version": "8.0.0",
+    "hash": "sha256-FU8qj3DR8bDdc1c+WeGZx/PCZeqqndweZM9epcpXjSo="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Abstractions",
+    "version": "8.0.1",
+    "hash": "sha256-zPWUKTCfGm4MWcYPU037NzezsFE1g8tEijjQkw5iooI="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.JsonWebTokens",
+    "version": "8.0.1",
+    "hash": "sha256-Xv9MUnjb66U3xeR9drOcSX5n2DjOCIJZPMNSKjWHo9Y="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Logging",
+    "version": "8.0.1",
+    "hash": "sha256-FfwrH/2eLT521Kqw+RBIoVfzlTNyYMqlWP3z+T6Wy2Y="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Protocols",
+    "version": "8.0.1",
+    "hash": "sha256-v3DIpG6yfIToZBpHOjtQHRo2BhXGDoE70EVs6kBtrRg="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Protocols.OpenIdConnect",
+    "version": "8.0.1",
+    "hash": "sha256-ZHKaZxqESk+OU1SFTFGxvZ71zbdgWqv1L6ET9+fdXX0="
+  },
+  {
+    "pname": "Microsoft.IdentityModel.Tokens",
+    "version": "8.0.1",
+    "hash": "sha256-beVbbVQy874HlXkTKarPTT5/r7XR1NGHA/50ywWp7YA="
+  },
+  {
+    "pname": "Microsoft.NET.Test.Sdk",
+    "version": "17.10.0",
+    "hash": "sha256-rkHIqB2mquNXF89XBTFpUL2z5msjTBsOcyjSBCh36I0="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "1.1.0",
+    "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
+  },
+  {
+    "pname": "Microsoft.OpenApi",
+    "version": "2.7.5",
+    "hash": "sha256-oYeR/8toy23G+YbVWfJUdMHPKdbfaYU2+0sQ9TIX0yA="
+  },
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
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "17.10.0",
+    "hash": "sha256-3YjVGK2zEObksBGYg8b/CqoJgLQ1jUv4GCWNjDhLRh4="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "18.4.0",
+    "hash": "sha256-ERL2goDaM0vUElW25DM/5lI2WplE5E6g9mhTegY0bC8="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.TestHost",
+    "version": "17.10.0",
+    "hash": "sha256-+yzP3FY6WoOosSpYnB7duZLhOPUZMQYy8zJ1d3Q4hK4="
+  },
+  {
+    "pname": "Microsoft.Win32.SystemEvents",
+    "version": "10.0.12",
+    "hash": "sha256-bQYUMa+kocicO7+FNtGRcYGrbJrOLFxmenfYFDS7N2k="
+  },
+  {
+    "pname": "MimeKit",
+    "version": "4.17.0",
+    "hash": "sha256-GpWv+8shoprshuPNB+H+C5saffiKQ6Pek3zhLUGklRo="
+  },
+  {
+    "pname": "Mono.Nat",
+    "version": "3.0.0",
+    "hash": "sha256-KH49R1YQ+8a/rzwwUPrE82QQTi8nxQc6b0KWyy+Tnp4="
+  },
+  {
+    "pname": "MonoTorrent",
+    "version": "3.0.2",
+    "hash": "sha256-R2XANCRRVAe1mOzccWV4So85kQYDU2pWSWOfrbXAigw="
+  },
+  {
+    "pname": "Moq",
+    "version": "4.18.4",
+    "hash": "sha256-JOmYlcTJdQOthRxnT0jAD6WG+NVLMmIV2BM9rNhNg3Q="
+  },
+  {
+    "pname": "NBuilder",
+    "version": "6.1.0",
+    "hash": "sha256-3EulDuYIUjs2PyKJVLzMgMr9opLik8A8v3hMZ10qEZ8="
+  },
+  {
+    "pname": "NETStandard.Library",
+    "version": "1.6.1",
+    "hash": "sha256-iNan1ix7RtncGWC9AjAZ2sk70DoxOsmEOgQ10fXm4Pw="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.1",
+    "hash": "sha256-K2tSVW4n4beRPzPu3rlVaBEMdGvWSv/3Q1fxaDh4Mjo="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.4",
+    "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
+  },
+  {
+    "pname": "NLog",
+    "version": "5.0.0",
+    "hash": "sha256-n7ts0V/V65LugiLLDmqCzWgVh1o+ObB0PdpNvB0OqoE="
+  },
+  {
+    "pname": "NLog",
+    "version": "5.2.5",
+    "hash": "sha256-QCYHzZ45Gf30NzJaVmGR8kKhIkfrVVjl+J+dliJe3gk="
+  },
+  {
+    "pname": "NLog",
+    "version": "5.5.0",
+    "hash": "sha256-WkuKGo3iEqJruQuRZXMksqIbAQjZbFIANcm0zZr/fYE="
+  },
+  {
+    "pname": "NLog",
+    "version": "5.5.1",
+    "hash": "sha256-cLAAj2QWWhbfh4vgnE/fLq5Rpr3uTe4ufnVWTig0nEo="
+  },
+  {
+    "pname": "NLog.Extensions.Logging",
+    "version": "5.5.0",
+    "hash": "sha256-gdhJP9V5lDHgRS8gpFDgW6CkkLKo+tACCqPvERLaZ68="
+  },
+  {
+    "pname": "NLog.Layouts.ClefJsonLayout",
+    "version": "1.0.5",
+    "hash": "sha256-mBHH0OlpW0dCa34jI2xBTg1J7EDfmNJqjdRJOA3khWQ="
+  },
+  {
+    "pname": "NLog.Targets.Syslog",
+    "version": "7.0.0",
+    "hash": "sha256-Yy6REt1UxkdFz+twa0zJVm635YHch7B6t9Pjj5FZUZc="
+  },
+  {
+    "pname": "NodaTime",
+    "version": "3.2.2",
+    "hash": "sha256-4ZABw5+MFhgwk9/nj1pKx6QzpqhVmDDxR/Pc1ZgP5Ug="
+  },
+  {
+    "pname": "Npgsql",
+    "version": "10.0.3",
+    "hash": "sha256-ddCXCSOoyfy7035OvnL+4LEDYqHjZyPoZ3ffG2coMW0="
+  },
+  {
+    "pname": "NUnit",
+    "version": "4.6.1",
+    "hash": "sha256-MLciW0cj9OO3gJ6FjqD/Kpp0S5yPYsTpSWtRTYG0Pvo="
+  },
+  {
+    "pname": "NUnit3TestAdapter",
+    "version": "6.3.0",
+    "hash": "sha256-1ahawX6sXR1gg9yzhi03CWeYBeCtSsruICjWYJnVbPk="
+  },
+  {
+    "pname": "NunitXml.TestLogger",
+    "version": "8.0.0",
+    "hash": "sha256-VhaKfzBvqHoa43pFWji1iscbGCpTAj93ipnyiaV/mYU="
+  },
+  {
+    "pname": "Openur.FFMpegCore",
+    "version": "5.4.0.37",
+    "hash": "sha256-8ngkSjRYqaEG6LvdCZ2q74v4i5hP2geRS9AYWkG291I="
+  },
+  {
+    "pname": "Openur.FFprobeStatic",
+    "version": "9.0.1.461",
+    "hash": "sha256-I1sXMT+OVd9OFUu6DeT0dT89F/rKWpxA/7zb0S+fuK0="
+  },
+  {
+    "pname": "Openur.Mono.Unix",
+    "version": "7.1.0.256",
+    "hash": "sha256-bRqSCTWyCXuUgXJ9rliKP5nYipK5DAwBcbmXCqRJVV4="
+  },
+  {
+    "pname": "Polly",
+    "version": "8.7.0",
+    "hash": "sha256-iMNusWW+4nuIvkNLUaoru23Roe9vpC140TOIHbLvewE="
+  },
+  {
+    "pname": "Polly.Contrib.WaitAndRetry",
+    "version": "1.1.1",
+    "hash": "sha256-InJ8IXAsZDAR4B/YzWCuEWRa/6Xf5oB049UJUkTOoSg="
+  },
+  {
+    "pname": "Polly.Core",
+    "version": "8.7.0",
+    "hash": "sha256-1AT4Xym9hn2Awgul9WErwXk2bBPN58P9XfRExrIPItg="
+  },
+  {
+    "pname": "RestSharp",
+    "version": "106.15.0",
+    "hash": "sha256-8UChXxz7AQmQpoozSBfwB6NVmt2+uJcN8TH7RtVfT7w="
+  },
+  {
+    "pname": "ReusableTasks",
+    "version": "4.0.0",
+    "hash": "sha256-8Z6wQaPQMXZFqvSi9WL5jdmLHolnLQwZmmG0+OUyPeo="
+  },
+  {
+    "pname": "Semver",
+    "version": "3.0.0",
+    "hash": "sha256-nX5ka27GY6pz9S73H6sLSQCrnAyyI9xDVdzrtlMp4BQ="
+  },
+  {
+    "pname": "Sentry",
+    "version": "5.16.3",
+    "hash": "sha256-pgovl+wH7yC62tjZR873bIOnJZ4vzwfPyGgY9iFzQpU="
+  },
+  {
+    "pname": "SharpZipLib",
+    "version": "1.4.2",
+    "hash": "sha256-/giVqikworG2XKqfN9uLyjUSXr35zBuZ2FX2r8X/WUY="
+  },
+  {
+    "pname": "SixLabors.ImageSharp",
+    "version": "3.1.12",
+    "hash": "sha256-FR8v74w4P/1AZdW5ARW0y8zgDqLtvhxQmL1CKv68xR0="
+  },
+  {
+    "pname": "SourceGear.sqlite3",
+    "version": "3.53.4",
+    "hash": "sha256-PrKw/AkB++CbeDloscGwAurHh4BT/kfTCed9ImgBDZo="
+  },
+  {
+    "pname": "Swashbuckle.AspNetCore.Annotations",
+    "version": "10.2.3",
+    "hash": "sha256-gIS3OGJ1/sxO4BVAWvaDmtom81SeVBKBNN6NJyfHSrs="
+  },
+  {
+    "pname": "Swashbuckle.AspNetCore.Swagger",
+    "version": "10.2.3",
+    "hash": "sha256-dTqnBh1DI/K3oSngYOMrXPmXDxMQPjCAMEQTOBcaKKs="
+  },
+  {
+    "pname": "Swashbuckle.AspNetCore.SwaggerGen",
+    "version": "10.2.3",
+    "hash": "sha256-6qF5z995SAqq0AkwSI4mK70Boww08amhW/YTOmUuLh8="
+  },
+  {
+    "pname": "Swashbuckle.AspNetCore.SwaggerUI",
+    "version": "10.2.3",
+    "hash": "sha256-7LJcUhAdEGhZ6CXIfjA1kDj+pZs3U6dgDTvX5KoXdIY="
+  },
+  {
+    "pname": "System.ComponentModel.Annotations",
+    "version": "5.0.0",
+    "hash": "sha256-0pST1UHgpeE6xJrYf5R+U7AwIlH3rVC3SpguilI/MAg="
+  },
+  {
+    "pname": "System.Configuration.ConfigurationManager",
+    "version": "6.0.0",
+    "hash": "sha256-fPV668Cfi+8pNWrvGAarF4fewdPVEDwlJWvJk0y+Cms="
+  },
+  {
+    "pname": "System.Data.SQLite",
+    "version": "2.0.4",
+    "hash": "sha256-XVqprPA1mcDt/OJd6bTRCzxAofLVUfSpHd28zOWKL1k="
+  },
+  {
+    "pname": "System.Diagnostics.EventLog",
+    "version": "10.0.12",
+    "hash": "sha256-2ncSip8VmA0RUSjJihsIs/6mfj8uVDh+QCng5X4wI8U="
+  },
+  {
+    "pname": "System.Diagnostics.EventLog",
+    "version": "6.0.0",
+    "hash": "sha256-zUXIQtAFKbiUMKCrXzO4mOTD5EUphZzghBYKXprowSM="
+  },
+  {
+    "pname": "System.Drawing.Common",
+    "version": "10.0.12",
+    "hash": "sha256-kuTRMA/YSNqA0tlpOdOtKH5bp1dyqeZ3H1M1LfvbCz8="
+  },
+  {
+    "pname": "System.Drawing.Common",
+    "version": "6.0.0",
+    "hash": "sha256-/9EaAbEeOjELRSMZaImS1O8FmUe8j4WuFUw1VOrPyAo="
+  },
+  {
+    "pname": "System.IdentityModel.Tokens.Jwt",
+    "version": "8.0.1",
+    "hash": "sha256-hW4f9zWs0afxPbcMqCA/FAGvBZbBFSkugIOurswomHg="
+  },
+  {
+    "pname": "System.IO.FileSystem.AccessControl",
+    "version": "5.0.0",
+    "hash": "sha256-c9MlDKJfj63YRvl7brRBNs59olrmbL+G1A6oTS8ytEc="
+  },
+  {
+    "pname": "System.Security.Cryptography.Pkcs",
+    "version": "10.0.0",
+    "hash": "sha256-d3sLG+LZ3+N/h/6gdJcVKOgbBO6wYb66NfXalAEDqnE="
+  },
+  {
+    "pname": "System.Security.Cryptography.ProtectedData",
+    "version": "6.0.0",
+    "hash": "sha256-Wi9I9NbZlpQDXgS7Kl06RIFxY/9674S7hKiYw5EabRY="
+  },
+  {
+    "pname": "System.Security.Permissions",
+    "version": "6.0.0",
+    "hash": "sha256-/MMvtFWGN/vOQfjXdOhet1gsnMgh6lh5DCHimVsnVEs="
+  },
+  {
+    "pname": "System.ServiceProcess.ServiceController",
+    "version": "10.0.12",
+    "hash": "sha256-gMjdlmK1QOhNXN7wu19MhQB4Re4grwMOz6uz/E8IU5E="
+  },
+  {
+    "pname": "System.ValueTuple",
+    "version": "4.6.1",
+    "hash": "sha256-Hb87MPcNdHQRlREDzFEKU8ZqtKN26bjyAiimJmm6LWI="
+  },
+  {
+    "pname": "System.Windows.Extensions",
+    "version": "6.0.0",
+    "hash": "sha256-N+qg1E6FDJ9A9L50wmVt3xPQV8ZxlG1xeXgFuxO+yfM="
+  }
+]
diff --git a/pkgs/by-name/wh/whisparr_2/package.nix b/pkgs/by-name/wh/whisparr_2/package.nix
index 01fad5f9f68b..d9b177ccc24a 100644
--- a/pkgs/by-name/wh/whisparr_2/package.nix
+++ b/pkgs/by-name/wh/whisparr_2/package.nix
@@ -1,97 +1,197 @@
 {
+  buildDotnetModule,
+  dotnetCorePackages,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  ffmpeg-headless,
   lib,
-  stdenv,
-
-  curl,
-  dotnet-runtime,
-  fetchurl,
-  icu,
-  libmediainfo,
-  makeWrapper,
-  mono,
-  openssl,
-  sqlite,
-  zlib,
-
+  nix-update-script,
   nixosTests,
+  nodejs-slim_24,
+  sqlite,
+  stdenvNoCC,
+  writeText,
+  yarnBuildHook,
+  yarnConfigHook,
 }:
-
 let
-  os = if stdenv.hostPlatform.isDarwin then "osx" else "linux";
-  system = stdenv.hostPlatform.system;
-  arch =
-    {
-      aarch64-darwin = "arm64";
-      aarch64-linux = "arm64";
-      x86_64-linux = "x64";
-    }
-    ."${system}" or (throw "Unsupported system: ${system}");
-  hash =
-    {
-      arm64-linux-hash = "sha256-hFZ27VAIBDW8c7oP+Nl0rj6T2CRbee8Qxf4CzZJmCL8=";
-      arm64-osx-hash = "sha256-oFqnQnbBGAD4x97FANbY091nJrzHRMewalASwgOul8s=";
-      x64-linux-hash = "sha256-ZRgCJf2GGV1B+QgmYh4OfX7nMfRBdN6pIg5pU6Q/KCQ=";
-      x64-osx-hash = "sha256-H5qLdiL4hEkg5g50zzrv1HdZMc6ji69O5GUrpHWkrdo=";
-    }
-    ."${arch}-${os}-hash";
+  inherit (stdenvNoCC.hostPlatform.extensions) sharedLibrary;
+  ffprobe = lib.getExe' ffmpeg-headless "ffprobe";
+  libsqlite3 = "${lib.getLib sqlite}/lib/libsqlite3${sharedLibrary}";
+  rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.hostPlatform.system;
 in
-stdenv.mkDerivation rec {
+buildDotnetModule (finalAttrs: {
   pname = "whisparr";
-  version = "2.0.0.2151";
+  version = "2.2.0-develop.404";
 
-  src = fetchurl {
-    name = "${pname}-${arch}-${os}-${version}.tar.gz";
-    url = "https://whisparr.servarr.com/v1/update/nightly/updatefile?runtime=netcore&version=${version}&arch=${arch}&os=${os}";
-    inherit hash;
+  src = fetchFromGitHub {
+    owner = "Whisparr";
+    repo = "Whisparr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k7lJdNxUYs54p0rjjNlQcdvLRf3DCGAOqxw+d9RqXMo=";
   };
 
   __structuredAttrs = true;
   strictDeps = true;
 
-  nativeBuildInputs = [ makeWrapper ];
+  postPatch = ''
+    mv src/NuGet.config NuGet.Config
+  '';
 
-  runtimeLibs = lib.makeLibraryPath [
-    curl
-    icu
-    libmediainfo
-    mono
-    openssl
-    sqlite
-    zlib
-  ];
+  installPath = "${placeholder "out"}/lib/whisparr/bin";
+
+  postInstall = ''
+    cp -a ${finalAttrs.passthru.frontend} "$dotnetInstallPath"/UI
+    cp ${finalAttrs.passthru.package_info} "$dotnetInstallPath"/../package_info
+    ln -sf ${libsqlite3} "$dotnetInstallPath"/libe_sqlite3${sharedLibrary}
+    ln -sf ${ffprobe} "$dotnetInstallPath"/ffprobe
+  '';
 
-  installPhase = ''
-    runHook preInstall
+  dotnet-sdk = dotnetCorePackages.sdk_10_0_1xx;
+  dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
 
-    rm -rf "Whisparr.Update"
+  nugetDeps = ./deps.json;
 
-    mkdir -p $out/{bin,share/${pname}-${version}}
-    cp -r * $out/share/${pname}-${version}/
+  projectFile = [
+    "src/NzbDrone.Console/Whisparr.Console.csproj"
+    "src/NzbDrone.Mono/Whisparr.Mono.csproj"
+  ];
+
+  executables = [ "Whisparr" ];
+
+  dotnetFlags = [
+    "--property:AssemblyConfiguration=v2-develop"
+    "--property:AssemblyVersion=${finalAttrs.versionForDotnet}"
+    "--property:Copyright=Copyright whisparr.com (${finalAttrs.meta.license.fullName})"
+    "--property:EnableAnalyzers=false"
+    "--property:RuntimeIdentifier=${rid}"
+    "--property:TargetFramework=net10.0"
+  ];
 
-    makeWrapper "${dotnet-runtime}/bin/dotnet" $out/bin/Whisparr \
-      --add-flags "$out/share/${pname}-${version}/Whisparr.dll" \
-      --prefix LD_LIBRARY_PATH : ${runtimeLibs}
+  __darwinAllowLocalNetworking = true;
+  doCheck = true;
 
-    runHook postInstall
+  preCheck = ''
+    ln -sf ${libsqlite3} _tests/net10.0/${rid}/libe_sqlite3${sharedLibrary}
+    ln -sf ${ffprobe} _tests/net10.0/${rid}/ffprobe
+  ''
+  + lib.optionalString stdenvNoCC.buildPlatform.isDarwin ''
+    export CFFIXED_USER_HOME="$HOME"
   '';
 
+  testProjectFile = [
+    "src/NzbDrone.Api.Test/Whisparr.Api.Test.csproj"
+    "src/NzbDrone.Common.Test/Whisparr.Common.Test.csproj"
+    "src/NzbDrone.Core.Test/Whisparr.Core.Test.csproj"
+    "src/NzbDrone.Host.Test/Whisparr.Host.Test.csproj"
+    "src/NzbDrone.Libraries.Test/Whisparr.Libraries.Test.csproj"
+    "src/NzbDrone.Mono.Test/Whisparr.Mono.Test.csproj"
+    "src/NzbDrone.Update.Test/Whisparr.Update.Test.csproj"
+    "src/Whisparr.Http.Test/Whisparr.Http.Test.csproj"
+  ];
+
+  # https://github.com/NixOS/nixpkgs/pull/491217
+  dotnetTestFlags = lib.optionals stdenvNoCC.buildPlatform.isDarwin [
+    "--environment:DOTNET_SYSTEM_NET_DISABLEIPV6=1"
+  ];
+
+  testFilters = [
+    "TestCategory!=IntegrationTest"
+    "TestCategory!=ManualTest"
+
+    # requires network access
+    "FullyQualifiedName!~NzbDrone.Core.Test.TvTests.RefreshEpisodeServiceFixture."
+  ]
+  ++ lib.optionals stdenvNoCC.buildPlatform.isDarwin [
+    # watches network address changes through configd, which is blocked in the sandbox
+    "FullyQualifiedName!~NzbDrone.Core.Test.Http.HttpProxySettingsProviderFixture."
+  ];
+
+  disabledTests = [
+    # sets the setgid bit, which is blocked in the sandbox
+    "NzbDrone.Mono.Test.DiskProviderTests.DiskProviderFixture.should_clear_setgid_on_set_folder_permissions"
+    "NzbDrone.Mono.Test.DiskProviderTests.DiskProviderFixture.should_preserve_setgid_on_set_folder_permissions"
+
+    # reads the OS release file, which does not exist in the sandbox
+    "NzbDrone.Mono.Test.EnvironmentInfo.ReleaseFileVersionAdapterFixture.should_get_version_info"
+  ]
+  ++ lib.optionals (stdenvNoCC.buildPlatform.isLinux && stdenvNoCC.buildPlatform.isAarch64) [
+    # mocked update feed has no aarch64-linux asset for older releases
+    "NzbDrone.Core.Test.UpdateTests.UpdatePackageProviderFixture.should_filter_develop_releases_for_v2_develop_branch"
+    "NzbDrone.Core.Test.UpdateTests.UpdatePackageProviderFixture.should_filter_stable_releases_for_v2_branch"
+  ]
+  ++ lib.optionals stdenvNoCC.buildPlatform.isDarwin [
+    # checks certificates through trustd, which is blocked in the sandbox
+    "NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pem_certificate"
+    "NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pkcs12_certificate"
+    "NzbDrone.Common.Test.Http.SslCertificateLoaderFixture.loadCertificateContext_includes_intermediate_in_chain"
+    "NzbDrone.Common.Test.Http.SslCertificateLoaderFixture.loadCertificateContext_loads_pem_chain_with_intermediate"
+    "NzbDrone.Common.Test.Http.SslCertificateLoaderFixture.loadCertificateContext_loads_pem_with_separate_key"
+    "NzbDrone.Common.Test.Http.SslCertificateLoaderFixture.loadCertificateContext_loads_pkcs12"
+    "NzbDrone.Common.Test.Http.SslCertificateLoaderFixture.loadCertificateContext_removes_duplicate_leaf_from_chain"
+  ];
+
   passthru = {
-    updateScript = ./update.sh;
+    frontend = stdenvNoCC.mkDerivation {
+      inherit (finalAttrs) src version;
+      pname = "${finalAttrs.pname}-frontend";
+
+      __structuredAttrs = true;
+      strictDeps = true;
+
+      nativeBuildInputs = [
+        nodejs-slim_24
+        yarnBuildHook
+        yarnConfigHook
+      ];
+
+      yarnOfflineCache = fetchYarnDeps {
+        yarnLock = "${finalAttrs.src}/yarn.lock";
+        hash = "sha256-n5AMe4PWvQPNIfmLsL47BA4jem6wzK9uCT7vQESQ/Ys=";
+      };
+
+      yarnBuildFlags = lib.cli.toCommandLineGNU { } { env = "production"; };
+
+      installPhase = ''
+        runHook preInstall
+        mv _output/UI "$out"
+        runHook postInstall
+      '';
+    };
+
+    package_info = writeText "${finalAttrs.pname}-package_info" (
+      lib.generators.toKeyValue { } {
+        PackageAuthor = "[NixOS](https://nixos.org)";
+        PackageVersion = finalAttrs.version;
+        UpdateMethod = "External";
+        UpdateMethodMessage = "Whisparr is managed by Nix. Update it through your system configuration.";
+      }
+    );
+
     tests = { inherit (nixosTests) whisparr_2; };
+
+    updateScript = nix-update-script {
+      extraArgs = lib.cli.toCommandLineGNU { } {
+        subpackage = "frontend";
+        use-github-releases = true;
+        version = "unstable";
+        version-regex = ''v(\d+\.\d+\.\d+-develop\.\d+)$'';
+      };
+    };
   };
 
   meta = {
+    changelog = "https://github.com/Whisparr/Whisparr/releases/tag/${finalAttrs.src.tag}";
     description = "Adult video collection manager for Usenet and BitTorrent users";
-    homepage = "https://wiki.servarr.com/en/whisparr";
-    changelog = "https://whisparr.servarr.com/v1/update/nightly/changes";
+    homepage = "https://github.com/Whisparr/Whisparr";
     license = lib.licenses.gpl3Only;
-    platforms = [
-      "aarch64-darwin"
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     mainProgram = "Whisparr";
     maintainers = with lib.maintainers; [ connor-grady ];
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+      fromSource
+    ];
   };
-}
+})
diff --git a/pkgs/by-name/wh/whisparr_2/update.sh b/pkgs/by-name/wh/whisparr_2/update.sh
deleted file mode 100755
index 108e2a286178..000000000000
--- a/pkgs/by-name/wh/whisparr_2/update.sh
+++ /dev/null
@@ -1,55 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused jq nix-prefetch
-#shellcheck shell=bash
-
-set -e
-
-dirname="$(dirname "$0")"
-
-updateVersion() {
-  version=$1
-  echo "Updating the version..."
-  sed -i "s#version = \"[0-9.]*\"#version = \"$version\"#" "$dirname/package.nix"
-}
-
-updateHash()
-{
-  version=$1
-  arch=$2
-  os=$3
-
-  system="${arch}-${os}"
-  hashKey="${system}-hash"
-
-  echo "Updating the hash for the \`${system}\` system..."
-  url="https://whisparr.servarr.com/v1/update/nightly/updatefile?runtime=netcore&version=${version}&arch=${arch}&os=${os}"
-  hash=$(nix-prefetch-url --type sha256 --name "whisparr-$system-$version.tar.gz" "$url")
-  sriHash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$hash")"
-
-  sed -i "s#$hashKey = \"[a-zA-Z0-9\/+-=]*\"#$hashKey = \"$sriHash\"#" "$dirname/package.nix"
-}
-
-echo "Checking for updates of Whisparr..."
-
-currentVersion=$(nix eval --raw -f "$dirname"/../../../.. whisparr_2.version)
-echo "Current version: \`$currentVersion\`."
-
-echo "Fetching the latest version..."
-latestVersion=$(
-  curl -s "https://whisparr.servarr.com/v1/update/nightly/changes?runtime=netcore&os=linux" |
-  jq -r .[0].version
-)
-
-if [[ "$currentVersion" == "$latestVersion" ]]; then
-  echo "Whisparr is up-to-date."
-  exit 0
-else
-  echo "New version is available: \`$latestVersion\`."
-fi
-
-updateHash "$latestVersion" arm64 linux
-updateHash "$latestVersion" arm64 osx
-updateHash "$latestVersion" x64 linux
-updateHash "$latestVersion" x64 osx
-
-updateVersion "$latestVersion"
