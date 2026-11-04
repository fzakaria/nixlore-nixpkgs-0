From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lean-engine: init at 0-unstable-2026-11-02
Date: Wed, 04 Nov 2026 00:31:20 +0000
Message-ID: <582928.patch.57dc77f9674b@nixpkgs.nixlore.dev>
In-Reply-To: <582928@nixpkgs.nixlore.dev>
References: <582928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582928/commits/57dc77f9674b6ac9571876cc866c6c8238f81845
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 pkgs/by-name/le/lean-engine/deps.json         | 357 ++++++++++++++++++
 pkgs/by-name/le/lean-engine/package.nix       |  83 ++++
 .../le/lean-engine/python-shutdown.patch      |  24 ++
 3 files changed, 464 insertions(+)
 create mode 100644 pkgs/by-name/le/lean-engine/deps.json
 create mode 100644 pkgs/by-name/le/lean-engine/package.nix
 create mode 100644 pkgs/by-name/le/lean-engine/python-shutdown.patch

diff --git a/pkgs/by-name/le/lean-engine/deps.json b/pkgs/by-name/le/lean-engine/deps.json
new file mode 100644
index 000000000000..8197a462d31c
--- /dev/null
+++ b/pkgs/by-name/le/lean-engine/deps.json
@@ -0,0 +1,357 @@
+[
+  {
+    "pname": "Accord",
+    "version": "3.6.0",
+    "hash": "sha256-MRjCuJgOL766ic2aOOhaPKm+yXAPppJGabZ7sDOXSFs="
+  },
+  {
+    "pname": "Accord.Fuzzy",
+    "version": "3.6.0",
+    "hash": "sha256-8PM4Bp67r7CKaCbaJmjj70m0NI8ETRHQCYdEJ1r7COk="
+  },
+  {
+    "pname": "Accord.MachineLearning",
+    "version": "3.6.0",
+    "hash": "sha256-yox2Cb9TL5Rbnzvk5Ce6GJR/PHThJmhmoYoVo0kKWBo="
+  },
+  {
+    "pname": "Accord.Math",
+    "version": "3.6.0",
+    "hash": "sha256-22dM0MKCxi+bcCxxXo635+CBYMS2IbT+uRwpOAhUOi0="
+  },
+  {
+    "pname": "Accord.Statistics",
+    "version": "3.6.0",
+    "hash": "sha256-E+6+lIyzJtPwjHJZoTqVuxkN99ljkgBJZBWiFUh7/m4="
+  },
+  {
+    "pname": "AsyncIO",
+    "version": "0.1.69",
+    "hash": "sha256-JQKq/U71NQTfPuUqj7z5bALe+d7G1o3GcI8kvVDxy6o="
+  },
+  {
+    "pname": "CloneExtensions",
+    "version": "1.3.0",
+    "hash": "sha256-z3ZnBwk2LRaCKPEPeJRUAzEXuoo4Onh6vNhNID/O93I="
+  },
+  {
+    "pname": "CsvHelper",
+    "version": "19.0.0",
+    "hash": "sha256-ZkWbtGxaKFCfdKULzvsOV6ErZwm6tIK8E/9idXuJ5DI="
+  },
+  {
+    "pname": "DotNetZip",
+    "version": "1.16.0",
+    "hash": "sha256-RlzHkO7DxCvRkr+gpM8Abs34XbovmBTmXfO7LtnE75E="
+  },
+  {
+    "pname": "DynamicInterop",
+    "version": "0.9.1",
+    "hash": "sha256-IB76dA0+K/y/2s/qYL7AfVOF0+6W2hVIBgf9YdZ1oJY="
+  },
+  {
+    "pname": "DynamicObj",
+    "version": "2.0.0",
+    "hash": "sha256-eJFOwglf5iY2kw+1Akrsv31b4sJq5kLvbhyt5XF1rmE="
+  },
+  {
+    "pname": "fasterflect",
+    "version": "3.0.0",
+    "hash": "sha256-UKw7vIqZEKOHjHaMcUqJ5RSgR9HkCHAGkwHAHsBpdCY="
+  },
+  {
+    "pname": "FSharp.Core",
+    "version": "6.0.2",
+    "hash": "sha256-JV4aCTlEgzWndr6H2Fr1XzVmh+/fSW6VWWjwbWIYn2A="
+  },
+  {
+    "pname": "FSharp.Core",
+    "version": "6.0.7",
+    "hash": "sha256-Cu7P3d4z1sB9ZXrykNnmIKfucrdQoqlyyBanCLDmNos="
+  },
+  {
+    "pname": "FSharp.Core",
+    "version": "8.0.300",
+    "hash": "sha256-BGDVf+oYfTgeqdS5iApzfT+rEhFN3P/9iuJDC1PuHZU="
+  },
+  {
+    "pname": "FSharp.Core",
+    "version": "8.0.400",
+    "hash": "sha256-wlrcAjjvI5YtnHR7kFH8uRUA4GomJYmqr41K5LYjCGs="
+  },
+  {
+    "pname": "Giraffe.ViewEngine.StrongName",
+    "version": "2.0.0-alpha1",
+    "hash": "sha256-Kl/czg4sUow256iRV8Xudk0cCbO1bEwC0WR8gZYP0GE="
+  },
+  {
+    "pname": "Humanizer.Core",
+    "version": "2.14.1",
+    "hash": "sha256-EXvojddPu+9JKgOG9NSQgUTfWq1RpOYw7adxDPKDJ6o="
+  },
+  {
+    "pname": "MathNet.Numerics",
+    "version": "5.0.0",
+    "hash": "sha256-RHJCVM6OxquJF7n5Mbe/oNbucBbkge6ULcbAczOgmVo="
+  },
+  {
+    "pname": "McMaster.Extensions.CommandLineUtils",
+    "version": "2.6.0",
+    "hash": "sha256-ByY7OeGVIIEHKaVMFs6Cg51Hxntm7QV5GFnqxMkKZs8="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.Html.Abstractions",
+    "version": "2.2.0",
+    "hash": "sha256-O3j05VLAwWTOX0QywPWK6nq5jnSES9/9zpcnmNaftPw="
+  },
+  {
+    "pname": "Microsoft.Bcl.AsyncInterfaces",
+    "version": "7.0.0",
+    "hash": "sha256-1e031E26iraIqun84ad0fCIR4MJZ1hcQo4yFN+B7UfE="
+  },
+  {
+    "pname": "Microsoft.Bcl.AsyncInterfaces",
+    "version": "8.0.0",
+    "hash": "sha256-9aWmiwMJKrKr9ohD1KSuol37y+jdDxPGJct3m2/Bknw="
+  },
+  {
+    "pname": "Microsoft.Bcl.HashCode",
+    "version": "1.1.1",
+    "hash": "sha256-gP6ZhEsjjbmw6a477sm7UuOvGFFTxZYfRE2kKxK8jnc="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis",
+    "version": "4.8.0",
+    "hash": "sha256-/zig0BqSceiABo5YcomZbmkdTUXMtjzEenKhrbF7B9U="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Analyzers",
+    "version": "3.3.4",
+    "hash": "sha256-qDzTfZBSCvAUu9gzq2k+LOvh6/eRvJ9++VCNck/ZpnE="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Common",
+    "version": "4.8.0",
+    "hash": "sha256-3IEinVTZq6/aajMVA8XTRO3LTIEt0PuhGyITGJLtqz4="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp",
+    "version": "4.8.0",
+    "hash": "sha256-MmOnXJvd/ezs5UPcqyGLnbZz5m+VedpRfB+kFZeeqkU="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp.Workspaces",
+    "version": "4.8.0",
+    "hash": "sha256-WNzc+6mKqzPviOI0WMdhKyrWs8u32bfGj2XwmfL7bwE="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.VisualBasic",
+    "version": "4.8.0",
+    "hash": "sha256-2h+TvYVwgU3bRI7YyQk6THs99BlrqCJBgHMlBuxK7KM="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.VisualBasic.Workspaces",
+    "version": "4.8.0",
+    "hash": "sha256-rhRfQFjCFEeeVQORnY8MSG2SPUeutswWT6bUixxPuS4="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Workspaces.Common",
+    "version": "4.8.0",
+    "hash": "sha256-X8R4SpWVO/gpip5erVZf5jCCx8EX3VzIRtNrQiLDIoM="
+  },
+  {
+    "pname": "Microsoft.DotNet.Interactive",
+    "version": "1.0.0-beta.24229.4",
+    "hash": "sha256-hHqx+Ki9p2b8aNjVRgq9Kvtxrmfg+x2gWde8DD3pnc8="
+  },
+  {
+    "pname": "Microsoft.DotNet.Interactive.Documents",
+    "version": "1.0.0-beta.24229.4",
+    "hash": "sha256-vZcKKycDkMtlQyWi4k2ydB3gjQ7GqBxJUts2cJoNbxM="
+  },
+  {
+    "pname": "Microsoft.DotNet.Interactive.Formatting",
+    "version": "1.0.0-beta.24229.4",
+    "hash": "sha256-JCfDcC7k+p+eBnFiMqEhJZRCub2ioCPHS6QC8LpREJ0="
+  },
+  {
+    "pname": "Microsoft.IO.RecyclableMemoryStream",
+    "version": "3.0.1",
+    "hash": "sha256-unFg/5EcU/XKJbob4GtQC43Ydgi5VjeBGs7hfhj4EYo="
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
+    "pname": "Microsoft.Win32.SystemEvents",
+    "version": "4.7.0",
+    "hash": "sha256-GHxnD1Plb32GJWVWSv0Y51Kgtlb+cdKgOYVBYZSgVF4="
+  },
+  {
+    "pname": "NaCl.Net",
+    "version": "0.1.13",
+    "hash": "sha256-Zy9ckPxrBcKy31g2pKc5uxF22jayw3ZmbrvDBW3MIlk="
+  },
+  {
+    "pname": "NetMQ",
+    "version": "4.0.1.6",
+    "hash": "sha256-KpnHfa9LEf7BpBTLwqWz6MGF5hwUlFChCqraC6P1ius="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.1",
+    "hash": "sha256-K2tSVW4n4beRPzPu3rlVaBEMdGvWSv/3Q1fxaDh4Mjo="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.2",
+    "hash": "sha256-ESyjt/R7y9dDvvz5Sftozk+e/3Otn38bOcLGGh69Ot0="
+  },
+  {
+    "pname": "NodaTime",
+    "version": "3.0.5",
+    "hash": "sha256-7lGt5B81OGyWvDmCnq+UAIoix2bGVhKgTbLrW/X4eGo="
+  },
+  {
+    "pname": "Plotly.NET",
+    "version": "5.0.0",
+    "hash": "sha256-sjsS75PIRIHYAUFpmqhgv8506LiYLWDhaP+mN2YEdME="
+  },
+  {
+    "pname": "Plotly.NET",
+    "version": "5.1.0",
+    "hash": "sha256-6b3moO+9RSlwGkrXJu76x1Xl41fEcMI2d8A0dfVPVBQ="
+  },
+  {
+    "pname": "Plotly.NET.CSharp",
+    "version": "0.13.0",
+    "hash": "sha256-j6HmyYnt0Z14Mugc2Fx7LlRU036PB/lRCnw/8puUOHI="
+  },
+  {
+    "pname": "Plotly.NET.Interactive",
+    "version": "5.0.0",
+    "hash": "sha256-ROfwgyyzLhnRyJhpgn7r/qC6hyxlXCVukRl4ptIOF+M="
+  },
+  {
+    "pname": "protobuf-net",
+    "version": "3.1.33",
+    "hash": "sha256-P4iEUGvRzR7GJShFz92UcAWqjpKjCQBuHyamWfkdKfI="
+  },
+  {
+    "pname": "protobuf-net.Core",
+    "version": "3.1.33",
+    "hash": "sha256-gS4GnrlI3Hf0H8Sl+f8st1S6PJeHCZrD1DeWBylKbbk="
+  },
+  {
+    "pname": "QLNet",
+    "version": "1.13.1",
+    "hash": "sha256-wW4ClUcEDLCvyH5O3P+XgVPQ3O2PZteE4soumCcfauU="
+  },
+  {
+    "pname": "QuantConnect.pythonnet",
+    "version": "2.0.68",
+    "hash": "sha256-d+HzZheEkUKBA5HqAefPGXWSzY3gsIMGyhs6nFU1jkg="
+  },
+  {
+    "pname": "RestSharp",
+    "version": "106.12.0",
+    "hash": "sha256-NGzveByJvCRtHlI2C8d/mLs3akyMm77NER8TUG6HiD4="
+  },
+  {
+    "pname": "SharpZipLib",
+    "version": "1.3.3",
+    "hash": "sha256-HWEQTKh9Ktwg/zIl079dAiH+ob2ShWFAqLgG6XgIMr4="
+  },
+  {
+    "pname": "System.CommandLine",
+    "version": "2.0.0-beta4.22272.1",
+    "hash": "sha256-zSO+CYnMH8deBHDI9DHhCPj79Ce3GOzHCyH1/TiHxcc="
+  },
+  {
+    "pname": "System.CommandLine.NamingConventionBinder",
+    "version": "2.0.0-beta4.22272.1",
+    "hash": "sha256-Ffzs51XiFraSX1efQRO1IyiNraIgi8aOdkRRzCT6DB4="
+  },
+  {
+    "pname": "System.ComponentModel.Annotations",
+    "version": "4.7.0",
+    "hash": "sha256-PxG9lvf2v/IAIs7LhO4Ur+EpX/L5nYbEs0D21gypoRs="
+  },
+  {
+    "pname": "System.ComponentModel.Composition",
+    "version": "6.0.0",
+    "hash": "sha256-7JyYbqWl1NHTNMJW12g6TtYfkemI52nOnX7OHWvp7ps="
+  },
+  {
+    "pname": "System.Composition",
+    "version": "7.0.0",
+    "hash": "sha256-YjhxuzuVdAzRBHNQy9y/1ES+ll3QtLcd2o+o8wIyMao="
+  },
+  {
+    "pname": "System.Composition.AttributedModel",
+    "version": "7.0.0",
+    "hash": "sha256-3s52Dyk2J66v/B4LLYFBMyXl0I8DFDshjE+sMjW4ubM="
+  },
+  {
+    "pname": "System.Composition.Convention",
+    "version": "7.0.0",
+    "hash": "sha256-N4MkkBXSQkcFKsEdcSe6zmyFyMmFOHmI2BNo3wWxftk="
+  },
+  {
+    "pname": "System.Composition.Hosting",
+    "version": "7.0.0",
+    "hash": "sha256-7liQGMaVKNZU1iWTIXvqf0SG8zPobRoLsW7q916XC3M="
+  },
+  {
+    "pname": "System.Composition.Runtime",
+    "version": "7.0.0",
+    "hash": "sha256-Oo1BxSGLETmdNcYvnkGdgm7JYAnQmv1jY0gL0j++Pd0="
+  },
+  {
+    "pname": "System.Composition.TypedParts",
+    "version": "7.0.0",
+    "hash": "sha256-6ZzNdk35qQG3ttiAi4OXrihla7LVP+y2fL3bx40/32s="
+  },
+  {
+    "pname": "System.Drawing.Common",
+    "version": "4.7.0",
+    "hash": "sha256-D3qG+xAe78lZHvlco9gHK2TEAM370k09c6+SQi873Hk="
+  },
+  {
+    "pname": "System.Net.Http.WinHttpHandler",
+    "version": "4.4.0",
+    "hash": "sha256-lK2Je9r3fBAnGuLdz9+qdwY7Ee+CQgMR4QK7LiZnaSg="
+  },
+  {
+    "pname": "System.Private.ServiceModel",
+    "version": "4.4.0",
+    "hash": "sha256-eaNuwkcx9rtgyhq/z7b5HCZcU/aKoehMHhrf5OZDJDw="
+  },
+  {
+    "pname": "System.Reactive",
+    "version": "6.0.0",
+    "hash": "sha256-hXB18OsiUHSCmRF3unAfdUEcbXVbG6/nZxcyz13oe9Y="
+  },
+  {
+    "pname": "System.Security.Permissions",
+    "version": "4.7.0",
+    "hash": "sha256-BGgXMLUi5rxVmmChjIhcXUxisJjvlNToXlyaIbUxw40="
+  },
+  {
+    "pname": "System.ServiceModel.Primitives",
+    "version": "4.4.0",
+    "hash": "sha256-6fYIdJoJs1oBLx/wbXpur4a4HNyfvEyY7klOREOD2mw="
+  },
+  {
+    "pname": "System.Windows.Extensions",
+    "version": "4.7.0",
+    "hash": "sha256-yW+GvQranReaqPw5ZFv+mSjByQ5y1pRLl05JIEf3tYU="
+  }
+]
diff --git a/pkgs/by-name/le/lean-engine/package.nix b/pkgs/by-name/le/lean-engine/package.nix
new file mode 100644
index 000000000000..2cb0a6ff70ed
--- /dev/null
+++ b/pkgs/by-name/le/lean-engine/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildDotnetModule,
+  dotnetCorePackages,
+  fetchFromGitHub,
+  python312,
+}:
+
+let
+  # The engine's Python bridge imports pandas while building its converters, so
+  # Python algorithms need an interpreter that has it. Python 3.12 is the
+  # version pythonnet supports.
+  python = python312.withPackages (ps: [ ps.pandas ]);
+in
+buildDotnetModule (finalAttrs: {
+  pname = "lean-engine";
+  version = "0-unstable-2026-11-02";
+
+  src = fetchFromGitHub {
+    owner = "QuantConnect";
+    repo = "Lean";
+    rev = "9ecfed98339c27849a2a708edc03455caf151e91";
+    hash = "sha256-lpPunWC+bDefz8axXK4MTHy9jgLi5zDWdGH/SOQpwqo=";
+  };
+
+  projectFile = "Launcher/QuantConnect.Lean.Launcher.csproj";
+  nugetDeps = ./deps.json;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+
+  patches = [ ./python-shutdown.patch ];
+
+  # DownloaderDataProvider and Optimizer.Launcher both carry a
+  # config.example.json, which `dotnet publish` refuses to lay down twice.
+  dotnetFlags = [ "-p:ErrorOnDuplicatePublishOutputFiles=false" ];
+
+  executables = [ "QuantConnect.Lean.Launcher" ];
+
+  makeWrapperArgs = [
+    # Python algorithms run through pythonnet, which loads libpython from this
+    # path.
+    "--set"
+    "PYTHONNET_PYDLL"
+    "${python312}/lib/libpython3.12.so"
+    "--prefix"
+    "PYTHONPATH"
+    ":"
+    "${python}/lib/python3.12/site-packages"
+    "--prefix"
+    "PATH"
+    ":"
+    "${python}/bin"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/lean-engine
+    cp -r Data $out/share/lean-engine/Data
+
+    # The published config keeps the data path of the repository layout, which
+    # points nowhere once installed. The Python path is the same story: the
+    # engine resolves `from AlgorithmImports import *` relative to its own
+    # directory.
+    substituteInPlace $out/lib/lean-engine/config.json \
+      --replace-fail '"data-folder": "../../../Data/"' "\"data-folder\": \"$out/share/lean-engine/Data\"" \
+      --replace-fail '"python-additional-paths": [],' "\"python-additional-paths\": [\"$out/lib/lean-engine\"],"
+  '';
+
+  # The Launcher has no tests of its own; the repository's test suite is a
+  # separate project with its own data set.
+  doCheck = false;
+
+  meta = {
+    description = "Algorithmic trading engine from QuantConnect";
+    homepage = "https://github.com/QuantConnect/Lean";
+    license = lib.licenses.asl20;
+    mainProgram = "QuantConnect.Lean.Launcher";
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+})
diff --git a/pkgs/by-name/le/lean-engine/python-shutdown.patch b/pkgs/by-name/le/lean-engine/python-shutdown.patch
new file mode 100644
index 000000000000..f2623133d21d
--- /dev/null
+++ b/pkgs/by-name/le/lean-engine/python-shutdown.patch
@@ -0,0 +1,24 @@
+Do not leak a GIL state when shutting Python down.
+
+`PythonInitializer.Shutdown` acquires the GIL into a local that is never
+disposed, so `Py.GILState`'s finalizer later runs on the GC's finalizer thread
+and throws
+
+    GIL must always be released, and it must be released from the same thread
+    that acquired it
+
+which aborts the process after the backtest has finished (exit code 134). It
+does not show up under the container's Python 3.11, but it does under the
+Python 3.12 used here. `PythonEngine.Shutdown` takes the GIL itself, so the
+extra acquisition is redundant.
+
+--- a/Common/Python/PythonInitializer.cs
++++ b/Common/Python/PythonInitializer.cs
+@@ -82,7 +82,6 @@
+ 
+                 try
+                 {
+-                    var pyLock = Py.GIL();
+                     Log.Trace($"PythonInitializer.Shutdown(): calling engine shutdown...");
+                     PythonEngine.Shutdown();
+                 }
