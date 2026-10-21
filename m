From: "Marcos Kanagawa" <marcos@kanagawa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uvtools: 7.0.3 -> 7.1.2
Date: Wed, 21 Oct 2026 16:21:34 +0000
Message-ID: <576909.patch.2cb12fd1cf8f@nixpkgs.nixlore.dev>
In-Reply-To: <576909@nixpkgs.nixlore.dev>
References: <576909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576909/commits/2cb12fd1cf8f6f677f1d0f73652fe2460522b275
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-5)
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/uv/uvtools/deps.json   | 272 +++++++++++++++-------------
 pkgs/by-name/uv/uvtools/package.nix |  15 +-
 2 files changed, 157 insertions(+), 130 deletions(-)

diff --git a/pkgs/by-name/uv/uvtools/deps.json b/pkgs/by-name/uv/uvtools/deps.json
index 8348d31fe512..1c43b4f8510a 100644
--- a/pkgs/by-name/uv/uvtools/deps.json
+++ b/pkgs/by-name/uv/uvtools/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "Avalonia",
-    "version": "12.1.3",
-    "hash": "sha256-3/tmBbAuFEhmyyN2XrWvclU3nrt+3nXPEQZvMkjYNzQ="
+    "version": "12.1.4",
+    "hash": "sha256-kM+WOg5f7X/A5c2c7+PBWbeN4IYnLD3d6Ux1y4P5xKw="
   },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
@@ -16,8 +16,8 @@
   },
   {
     "pname": "Avalonia.Controls.ColorPicker",
-    "version": "12.1.3",
-    "hash": "sha256-gNusbpdl2w1h4ENp+K8r+CZ0jNLLrTLlNgpw6lhRnhk="
+    "version": "12.1.4",
+    "hash": "sha256-Sx1gP65XY3Y92K8/84W+nFyky1wENMQ2D9Sa2QrlfgY="
   },
   {
     "pname": "Avalonia.Controls.DataGrid",
@@ -26,38 +26,43 @@
   },
   {
     "pname": "Avalonia.Desktop",
-    "version": "12.1.3",
-    "hash": "sha256-y3ZqNYglcHlE0Z8iC9DKkiySEZ3a1wG42M2aJXjMnDs="
+    "version": "12.1.4",
+    "hash": "sha256-XaV99PVtMvOJRHXahp01ValoCF9dk7c7P1ron3ClzVg="
   },
   {
     "pname": "Avalonia.Fonts.Inter",
-    "version": "12.1.3",
-    "hash": "sha256-9rSwNg8uc1w/5Pzuw2fxC6I7U1271HrChMUkUeg5Lko="
+    "version": "12.1.4",
+    "hash": "sha256-ttm0xKYJcJlilVO0AIUeEhJ2d8FBGOgsBC/3rtN6VIs="
   },
   {
     "pname": "Avalonia.FreeDesktop",
-    "version": "12.1.3",
-    "hash": "sha256-KUgO49V84mV4sgmKNNFPevnbjmyCndIrpSfmLTh8FHU="
+    "version": "12.1.4",
+    "hash": "sha256-5ol5EzhTOUOiRtNSIFXttEIpqhnreoIzgB8Niftj2nI="
   },
   {
     "pname": "Avalonia.FreeDesktop.AtSpi",
-    "version": "12.1.3",
-    "hash": "sha256-AZSQga8H29EFuPgJKcEFYcolLv87p04d8m0LCvboXcw="
+    "version": "12.1.4",
+    "hash": "sha256-2NKWgMF65G6Id3XmhA+Ww35oAW+e2su7e2LUU+VoVkk="
   },
   {
     "pname": "Avalonia.HarfBuzz",
-    "version": "12.1.3",
-    "hash": "sha256-a8iP29LyZLjHsy4cjHcVMpCYlfE4P6qDJZQPDRqqtzQ="
+    "version": "12.1.4",
+    "hash": "sha256-9S5cG2oAiG70aBbtL8miwohEKJsa8wvX6iR+Ig0gwMs="
+  },
+  {
+    "pname": "Avalonia.Headless",
+    "version": "12.1.4",
+    "hash": "sha256-E55DkNGvgMsBUQvSddV3stW6M2SAgkd4iyt6TW3sOiE="
   },
   {
     "pname": "Avalonia.Native",
-    "version": "12.1.3",
-    "hash": "sha256-Zh+hlPbeeFZHoZ7KaTSVhJb60tDypN2i55H1Zc0siO4="
+    "version": "12.1.4",
+    "hash": "sha256-QY2/RSUnSMUpWpSENtZG7ZDVSlhy6DUkZ9GBWHvBtR0="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "12.1.3",
-    "hash": "sha256-+JL6fQxCz44Bc5jGoeM1DlMqRt+TsCw4T7oL4/auFpY="
+    "version": "12.1.4",
+    "hash": "sha256-4RX1FD7w/HRc8XG7kmrRCD7UyDPKl3oOsRvbDEFgX1w="
   },
   {
     "pname": "Avalonia.Skia",
@@ -66,13 +71,13 @@
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "12.1.3",
-    "hash": "sha256-4pykG9/rHJQTYWA+LGna9H6pBoFBajEp/QVVlWeIHio="
+    "version": "12.1.4",
+    "hash": "sha256-9C4S0G35KuEW5bqqxeAxnOwJDZkKMD7cGv0OfCAqbmk="
   },
   {
     "pname": "Avalonia.Themes.Fluent",
-    "version": "12.1.3",
-    "hash": "sha256-ZuMdfXYWi9DNBQ0zJKVJeR3kauCD0TPQzuVfP2UbwbE="
+    "version": "12.1.4",
+    "hash": "sha256-CywxfuTbybEsnLVk1PmbEIcrZVpFDJGmasBj2QVqPDg="
   },
   {
     "pname": "Avalonia.Themes.Simple",
@@ -81,13 +86,13 @@
   },
   {
     "pname": "Avalonia.Win32",
-    "version": "12.1.3",
-    "hash": "sha256-2I8/64NBvcOiwmIqj66rhdOpSTSgL4JZLmMb5qqUtyk="
+    "version": "12.1.4",
+    "hash": "sha256-dDq+riEPKHuEakLSkrLYzIWzRb743xOgHkgdJSCQuBs="
   },
   {
     "pname": "Avalonia.X11",
-    "version": "12.1.3",
-    "hash": "sha256-pjrYlZ9nVRNpp5A3UVDZOfcqGx60AOFlj+VUbg94hC4="
+    "version": "12.1.4",
+    "hash": "sha256-wQF50to9DX36dbppioBnSjvtm1Gk06ROyCmDLGjm1pY="
   },
   {
     "pname": "AvaloniaUI.DiagnosticsSupport",
@@ -116,28 +121,33 @@
   },
   {
     "pname": "DotNext",
-    "version": "6.8.0",
-    "hash": "sha256-VwAd2tSxnh8vsTiEdusAEUiEq+F5uERYE2Avvoz+fNY="
+    "version": "6.11.0",
+    "hash": "sha256-IHXgLs/nebvGPKreb2kYygx6lZKFHsuq5XxeR5Ls+FQ="
+  },
+  {
+    "pname": "DotNext",
+    "version": "6.9.0",
+    "hash": "sha256-j0bn0ueRbA7VgkGFfwPLFWex8C6Ii6u+rz0Ni8XABKE="
   },
   {
     "pname": "DotNext.IO",
-    "version": "6.8.0",
-    "hash": "sha256-w1R3X4YOR+qTCGaWY2n4nnzZqQubvocviroSexarBQg="
+    "version": "6.9.0",
+    "hash": "sha256-yy8JP0cOVTJ7ZUGU2GXkm2PgTJVeOuEY1nEpEOqttiQ="
   },
   {
     "pname": "Emgu.CV",
-    "version": "4.13.0.5924",
-    "hash": "sha256-eqQOx679igyQHBhnJ0J7YnxosaPu7XHod/EQL5xCDfM="
+    "version": "5.0.0.6584",
+    "hash": "sha256-kLAWIPHFWBxqoDREXfhtH5tka1fBWDdsbs1tGzxO8eQ="
   },
   {
     "pname": "EmguExtensions",
-    "version": "0.2.1",
-    "hash": "sha256-qVeC8iUWOpLpbLaSdLT2pOubuKDF+ykyEbm+Dd/2YQs="
+    "version": "0.3.0",
+    "hash": "sha256-jZaZtMuPNrKp/ErfrpFKzKWxr+hjRtonEPHV4wJMKT8="
   },
   {
     "pname": "EmguExtensions.Avalonia",
-    "version": "0.2.1",
-    "hash": "sha256-Xy4LUjv3STGYKwOWzt3Y2YyBXEHPO/GpjB1dbP3vZUU="
+    "version": "0.3.0",
+    "hash": "sha256-8tbcDtyHlrnkuZO/mCAwoHI6/18MgskSw7E5kiC8VFg="
   },
   {
     "pname": "ExCSS",
@@ -176,13 +186,13 @@
   },
   {
     "pname": "Markdig",
-    "version": "1.4.0",
-    "hash": "sha256-vdhDU6P0mfmJ8xEbM6zuvZQ0+KBpyos9oqBl8iMOe68="
+    "version": "1.4.1",
+    "hash": "sha256-5xcFdO9Wa8Tol7B2lC+LmfJOwU+9gc0wn7XjWcOIR70="
   },
   {
     "pname": "MarkView.Avalonia",
-    "version": "12.3.0",
-    "hash": "sha256-djroD4U5MNOnxZIYFPAed5Wq9YvH713QH0aMZ3Eiq/Q="
+    "version": "12.4.0",
+    "hash": "sha256-vDpl7d3OlQYokJ2vAMLHJgMI+goW3mRytWGck896+M4="
   },
   {
     "pname": "Material.Icons",
@@ -231,8 +241,8 @@
   },
   {
     "pname": "Microsoft.Build.Tasks.Git",
-    "version": "10.0.401",
-    "hash": "sha256-nGvkY1TljHYGP8Bsx2s1RCti0S1DMSZZcIi9eq6cp9o="
+    "version": "10.0.403",
+    "hash": "sha256-nSGnEen86Ws06MAvEAabxmo4HYSikS5loU3JxBETXik="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Analyzers",
@@ -261,8 +271,8 @@
   },
   {
     "pname": "Microsoft.CodeCoverage",
-    "version": "18.10.1",
-    "hash": "sha256-j6kLSrn2sJA6sUf+tcDAfwI9maDTjU5+xZl7qd+5pEA="
+    "version": "18.11.0",
+    "hash": "sha256-LtwMOSvgnnrJqb5Eitfe2NzDTfyL/aA1+6ME3QuHsWg="
   },
   {
     "pname": "Microsoft.DotNet.PlatformAbstractions",
@@ -301,8 +311,8 @@
   },
   {
     "pname": "Microsoft.NET.Test.Sdk",
-    "version": "18.10.1",
-    "hash": "sha256-12rO5bWnSE7xdrZg4zgRxu8/M4vUdR46ov0xiz2y/P4="
+    "version": "18.11.0",
+    "hash": "sha256-/1MSqQk5mBfbireHE56TXAFtZcCnUguJzCbXdcWfTac="
   },
   {
     "pname": "Microsoft.NETCore.App.Host.linux-arm64",
@@ -356,188 +366,188 @@
   },
   {
     "pname": "Microsoft.SourceLink.Common",
-    "version": "10.0.401",
-    "hash": "sha256-pMxNSTNnCuTGDP9BW1hz9Z/9iStpGEqu7+T4SX/tpJo="
+    "version": "10.0.403",
+    "hash": "sha256-6Z166kAgQtBPqklxcJcY6/JWQGtMWfcAyxyKc5hZxqI="
   },
   {
     "pname": "Microsoft.SourceLink.GitHub",
-    "version": "10.0.401",
-    "hash": "sha256-uKCLYg1Nh6g4AkwCkrN8PS6dmKxvzXDsGKQN1KXp7QM="
+    "version": "10.0.403",
+    "hash": "sha256-nDJS+MvhVHv4wSt8Zae8KJhbqy1Zj/l8E+AQTCLYDNU="
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "18.10.1",
-    "hash": "sha256-rtEsNPmOjjL1VCi6CRCLROMsbIia6sv6rGYciKUkbW8="
+    "version": "18.11.0",
+    "hash": "sha256-0GvcoaIgSzFC852Y45MaAeC8X1fm9TYZefnCo5gV9Xg="
   },
   {
     "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "18.10.1",
-    "hash": "sha256-1lLjkHDqSCMGjopGg0KwaNnztQrh/aP7V7E+ydtkgiw="
+    "version": "18.11.0",
+    "hash": "sha256-9FCOMysBeMWKtTlNdbt24pIQhd+9GUJi/WTAdp9KjMM="
   },
   {
     "pname": "NativeCompressions",
-    "version": "1.0.1",
-    "hash": "sha256-h3516RMy+TiG03vHvuCb1I5o6CFEp7v7LxyzmhgKGxY="
+    "version": "1.2.0",
+    "hash": "sha256-tBmv740xIUTs5I8pbHms8kAmmI6C6nyBNakqCdsK66k="
   },
   {
     "pname": "NativeCompressions.LZ4",
-    "version": "1.0.1",
-    "hash": "sha256-ugD5M4rp2nVbQhCt83SzQHyHw34FxeLKrKZX3tIFc+E="
+    "version": "1.2.0",
+    "hash": "sha256-P815OlUSyM1/Q6agzDxxc9n4EggTFEWCfE07iIPffVQ="
   },
   {
     "pname": "NativeCompressions.LZ4.Core",
-    "version": "1.0.1",
-    "hash": "sha256-frzycQX1Y/xtiA9obwgHqtEvl2FB53SZdG4sy8Sy6pw="
+    "version": "1.2.0",
+    "hash": "sha256-M8ziRROxwYNTTKYp0abTVFLzwFz0jjczFWBRuEIGS/g="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime",
-    "version": "1.0.1",
-    "hash": "sha256-05TPLEaG8STqzzKBrJCQDWLmFLBgln+LYXcC6mWKYJI="
+    "version": "1.2.0",
+    "hash": "sha256-4jBi/JfTvJocsgOEbOmK+fm1Mi8HBiucA7qDisgnuA8="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.android-arm",
-    "version": "1.0.1",
-    "hash": "sha256-Lq85qQzgOOyaMzIQvbwQECU6bCoHLfR8HBMn/kE4TEI="
+    "version": "1.2.0",
+    "hash": "sha256-9SowTIhAhN1jt4nIBMWqvL/Q7gzyPun+sq76aF/pgyM="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.android-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-91xJ8bqT6UE398E7ShwLVdSxx2NtoAwc4tMUc+GZPOM="
+    "version": "1.2.0",
+    "hash": "sha256-PhbMwj2hgpGMApDET5+txpP1YwOMCIshbgQKWYwO7M0="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.android-x64",
-    "version": "1.0.1",
-    "hash": "sha256-oeoeNcD/bzJxE3Sl5j5oeiR9meZcPA5ih2p3gcRAhuU="
+    "version": "1.2.0",
+    "hash": "sha256-0ntoG9vUavTNSdJJbqBJOkHAxlZ4/soH6e1jpXSlgFM="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.ios-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-JN1rnIzUPkI0xyyTNJ/MtuggQbuWJ9IMWtJ6+1NVX8s="
+    "version": "1.2.0",
+    "hash": "sha256-Ic3KH8Jvv5mOxfk2KI+PitXabCLkRbdzLfZ4syBppio="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.ios-x64",
-    "version": "1.0.1",
-    "hash": "sha256-zq4rvRDFyTXUJ9zHseQdNi6StGs6JwHL5zhaIBnIezY="
+    "version": "1.2.0",
+    "hash": "sha256-BU9f+3Nm5eLVx3Q09Mq//kMJ7wDHvVW37LWVgVI5Hv8="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.linux-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-oMySWDaOe2VLk8C8icFz44UIVx12Nf3aWx0nbyuiok8="
+    "version": "1.2.0",
+    "hash": "sha256-i2H2pl9X8ULTupp8pwtYVq6PITeYzir/9A3FHmbagIM="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.linux-x64",
-    "version": "1.0.1",
-    "hash": "sha256-uUqH0000dQHKtKVF5/xa71LTiDwQ3+yrc8c1aa2tXdc="
+    "version": "1.2.0",
+    "hash": "sha256-Wp3cGQXZOJ7isE/rlv09plxyxptmpqf2LobosTaFQMI="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.maccatalyst-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-AF4QnDbt0WFqFiKaFhGTjONZPRkJC6K2uR4HuisAiJ4="
+    "version": "1.2.0",
+    "hash": "sha256-3ix1loQCDek3QiSKnezSb8RVubQjnjUE6ivHAXU9vDk="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.maccatalyst-x64",
-    "version": "1.0.1",
-    "hash": "sha256-xvA25D+AZKAgayCS7JxyKsgj1jDIYlbSBygoBDLYX7E="
+    "version": "1.2.0",
+    "hash": "sha256-gEhqYqpJRhitl0NAXgpcxCeD0+guRiqS9wU8DUu4Kys="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.osx-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-LN20o7PtzSlMLm7ROCCMxXo8KQX2RcZ7td3JrnQn7fg="
+    "version": "1.2.0",
+    "hash": "sha256-zY73UttIzhJ5tcaEMNjmyxzEboBSF31tMAaFpJUrN5Q="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.osx-x64",
-    "version": "1.0.1",
-    "hash": "sha256-iHpqeJcPMzMHPgyyRlQoeReeNUns6heViPOW9Pm0mtI="
+    "version": "1.2.0",
+    "hash": "sha256-Dolyw1rlDzMYdnt1kTT75hspwjETKbEAfxPqkEYlqQU="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.win-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-26cuWHvUKW5fLyEx9lVSr8UrRvdsyt2L3wy3QB7XX38="
+    "version": "1.2.0",
+    "hash": "sha256-88lTpk82RzEDQf5LEQqVcA7zJdx6SRMvQ1Z+8EukzUg="
   },
   {
     "pname": "NativeCompressions.LZ4.Runtime.win-x64",
-    "version": "1.0.1",
-    "hash": "sha256-YLvSMTpV89Z8CFxO8cfVCgtXM9wcv/8UFWXIC/ZhVVQ="
+    "version": "1.2.0",
+    "hash": "sha256-9n/enQ2CQHnLP08uTNnEJrJpUAQCqPkh4X9gOB1PfGc="
   },
   {
     "pname": "NativeCompressions.Zstandard",
-    "version": "1.0.1",
-    "hash": "sha256-Qh+DHZkWXu3WRwofOhU4MGNTzSRZrc5IzsIfLq4+2bk="
+    "version": "1.2.0",
+    "hash": "sha256-RLlCUmHz57VyDLZWJKBJvwYsZu3pXnKFKItinA9K2h4="
   },
   {
     "pname": "NativeCompressions.Zstandard.Core",
-    "version": "1.0.1",
-    "hash": "sha256-rr7QciyyI8A2qAL2xzd6BOb5DnB4rG/IeaEEXXbzZeM="
+    "version": "1.2.0",
+    "hash": "sha256-eeBS+ObHMFSHyEdMGtyvPwTNScHT/zMLQbgeAJZG05k="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime",
-    "version": "1.0.1",
-    "hash": "sha256-IqvFqNn43C/DGQNFr/qDDq0f8imyH5Nc1+9CNwaJ8sU="
+    "version": "1.2.0",
+    "hash": "sha256-Vs0Im9d6+jk7MvQDn1DWljwQidcDRgXL200rnTc9Xhw="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.android-arm",
-    "version": "1.0.1",
-    "hash": "sha256-Jq9zjLgADx9G07KXQV+JDsB/RpqF+MgIaH4hgT68yNo="
+    "version": "1.2.0",
+    "hash": "sha256-Hf+Oxt4SPp3Lr00EKe35iaA01e9iTabD5HoLkYD3P1I="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.android-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-Ly/2ZbZZIdXmf9F+wwV+pB57s7wP11L+qmKTmpogr6E="
+    "version": "1.2.0",
+    "hash": "sha256-t2LvY816gzNOEXAJB6dtCV7ooxjYysR7L2gKbE18+B8="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.android-x64",
-    "version": "1.0.1",
-    "hash": "sha256-z6d8ud+KT8Kba+NnFSb6Pu4IjuGOMQ6RRaGT8L4DfCg="
+    "version": "1.2.0",
+    "hash": "sha256-EGQjdJ+h0u+xKTq0fkNtmd3YYnZQ7xnNCWzkn5imKRw="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.ios-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-cbb0A6GI6iwXdr8tMF8fPsrM5/IESdJw6sq58aeh2Y8="
+    "version": "1.2.0",
+    "hash": "sha256-YpMkSDXRFj3MIrwgJMHf2IdmXw8C/MI1xmF5+3xRKkg="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.ios-x64",
-    "version": "1.0.1",
-    "hash": "sha256-mRmgadnHcSgubS4M+g5UVQZrpRqPcPcXX/NiC63BwkE="
+    "version": "1.2.0",
+    "hash": "sha256-fcLgJD4KU1u23Tks62QfYEUA/tJtQRWlGBLWA8wDbxc="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.linux-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-QFwYSnk3SshCtem7gfrS669oxy4j9Cjr4Ls4VXDof+k="
+    "version": "1.2.0",
+    "hash": "sha256-wLEt6+MjfSzlAIiQD8A7G4lEckdLsDxx9ga393bcTS8="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.linux-x64",
-    "version": "1.0.1",
-    "hash": "sha256-bj/LranyzemQE8IBCn8cYGQL65vU5ywtW5+4o33iXOo="
+    "version": "1.2.0",
+    "hash": "sha256-6JjxMEAhMFQ+ucat4jUI1zN6yyWViJlSAYDwvjWfyQo="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.maccatalyst-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-yBgp77+TxXz+Zl9FlgXcL1SOBZUVf1hLLlUMut1ys88="
+    "version": "1.2.0",
+    "hash": "sha256-m+u/aGuThEHqW27OS2dsfNGLyZvmBkBr2cDlFljwG94="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.maccatalyst-x64",
-    "version": "1.0.1",
-    "hash": "sha256-5WyMjUS19C/ePFtS972a5A6+F3Mpi+84xofMSq8Nvj0="
+    "version": "1.2.0",
+    "hash": "sha256-ML1u2ksBHVpUiahU16hPzsvjzrahqGBuuCteYbFYf5w="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.osx-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-ZSlln6PWjeieC3yI+uYS0r8KwljTBcDJ6Y8TPk/Rsc8="
+    "version": "1.2.0",
+    "hash": "sha256-Q39fb++3Ugq5HduxvjjpTjb+qVwcCK1Id0MzBsDZ8Xs="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.osx-x64",
-    "version": "1.0.1",
-    "hash": "sha256-7j5E10aZrn63b1Azv1QT98JgUxvND77gv260fHxpf1I="
+    "version": "1.2.0",
+    "hash": "sha256-wpQxkSl4quSawV34+gMolapIrWAhWQpqNSQ5YWGSSBI="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.win-arm64",
-    "version": "1.0.1",
-    "hash": "sha256-e5nB0dd6KXbrnfv0PKOr3y/kIuiXTPDw6GIxaUD9uao="
+    "version": "1.2.0",
+    "hash": "sha256-EDbch4TPr8F39AQ/z/QBp8VZr1RBe2rsQIlPuwt07mo="
   },
   {
     "pname": "NativeCompressions.Zstandard.Runtime.win-x64",
-    "version": "1.0.1",
-    "hash": "sha256-TgKqeZdUF+MuDv6YsFnBzk2S5WlwJBpWy3Tkj2vuEQQ="
+    "version": "1.2.0",
+    "hash": "sha256-qb6cxT8XcXReo/tnFZTdWoa+DAPr1tuFIUPN9vyEXhA="
   },
   {
     "pname": "ObservableCollections",
@@ -576,8 +586,8 @@
   },
   {
     "pname": "SixLabors.ImageSharp",
-    "version": "4.1.2",
-    "hash": "sha256-vAvrIqy5gwkhrjHb75PjHg+P7iYbcLqv8AuW5p7JKKM="
+    "version": "4.1.3",
+    "hash": "sha256-KZfKIixSnoUfnjGykmzAmyJMHwFrXk91xtrRfugXquI="
   },
   {
     "pname": "SkiaSharp",
@@ -651,14 +661,24 @@
   },
   {
     "pname": "System.CommandLine",
-    "version": "2.0.12",
-    "hash": "sha256-SUCaKOYrCvfw3JjQcJhyXryXaa8ao7BmctGfYoR7zuk="
+    "version": "2.0.14",
+    "hash": "sha256-JtMJJZrE/8x2CS8PVklFnnfzIUM5D5gBmuI7bSxZJmc="
   },
   {
     "pname": "System.IO.Hashing",
     "version": "10.0.12",
     "hash": "sha256-2RjeBEFopI4UinPoTG22+P6lcJY4SNxMA2MarZeVjdE="
   },
+  {
+    "pname": "System.IO.Hashing",
+    "version": "10.0.13",
+    "hash": "sha256-UudWV2IQhjERtHAWD7oUcu4q2b1pOPzAOcsH7xdYszQ="
+  },
+  {
+    "pname": "System.IO.Hashing",
+    "version": "10.0.14",
+    "hash": "sha256-hpF7r7Y0xNBt1/B8X3RRQf6iIPZOE+dldoDoHaxo+UE="
+  },
   {
     "pname": "System.IO.Hashing",
     "version": "8.0.0",
@@ -716,8 +736,8 @@
   },
   {
     "pname": "xunit.runner.visualstudio",
-    "version": "4.0.0",
-    "hash": "sha256-1CY2ZY7UEnMdeTFXW4dX4xHD1mB4VWuU1Rsa8ROHcQE="
+    "version": "4.0.1",
+    "hash": "sha256-c9jZppuLQF9rD6JGr+38OvuHBhWJ+XKyUPpDQP9Gn/U="
   },
   {
     "pname": "ZLinq",
diff --git a/pkgs/by-name/uv/uvtools/package.nix b/pkgs/by-name/uv/uvtools/package.nix
index 927be9e78301..721c60b2f8c3 100644
--- a/pkgs/by-name/uv/uvtools/package.nix
+++ b/pkgs/by-name/uv/uvtools/package.nix
@@ -9,6 +9,7 @@
   autoPatchelfHook,
   copyDesktopItems,
   makeDesktopItem,
+  perl,
   emgucv,
   fontconfig,
   freetype,
@@ -30,7 +31,7 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "uvtools";
-  version = "7.0.3";
+  version = "7.1.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -39,7 +40,7 @@ buildDotnetModule (finalAttrs: {
     owner = "sn4k3";
     repo = "UVtools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ViCOAgKHOCWSBhknXgPnJnL6rxqS7bM+7NB1Hshp9UQ=";
+    hash = "sha256-dZMtoFYGXyyZhNMvgOO0Rhaq2gZe/TjTuLiXJFTo3PQ=";
   };
 
   # UVtools.Core reaches OpenCV through Emgu.CV, whose native half upstream
@@ -48,7 +49,7 @@ buildDotnetModule (finalAttrs: {
   postPatch = ''
     # libcvextern.so and the managed Emgu.CV assembly have to come from the
     # same Emgu CV release to be compatible
-    if ! grep -q 'Include="Emgu.CV" Version="${emgucv.version}\.' UVtools.Core/UVtools.Core.csproj; then
+    if ! grep -q "<EmguCvVersion>${emgucv.version}\\." Directory.Build.props; then
       echo "Emgu.CV does not match emgucv ${emgucv.version}; the emgucv package needs updating alongside this one." >&2
       exit 1
     fi
@@ -57,7 +58,12 @@ buildDotnetModule (finalAttrs: {
     install -Dm444 ${lib.getLib emgucv}/lib/libcvextern.so \
       build/platforms/${dotnetCorePackages.systemToDotnetRid stdenv.hostPlatform.system}/libcvextern.so
 
-    sed -i '/Emgu\.CV\.runtime\.mini/d' UVtools.Core/UVtools.Core.csproj
+    # v7.1 declares multi-line platform runtime references and a Linux x64
+    # copy rule.  Replace all of them with libcvextern.so built from source.
+    perl -0pi -e '
+      s{\s*<PackageReference\s+Include="Emgu\.CV\.runtime\.mini\.[^"]+".*?/\>\s*}{}gs;
+      s{\s*<ItemGroup\b(?:(?!</ItemGroup>).)*PkgEmgu_CV_runtime_mini_ubuntu-24_04-x64(?:(?!</ItemGroup>).)*</ItemGroup>\s*}{}gs;
+    ' UVtools.Core/UVtools.Core.csproj
   '';
 
   projectFile = [
@@ -80,6 +86,7 @@ buildDotnetModule (finalAttrs: {
   nativeBuildInputs = [
     autoPatchelfHook
     copyDesktopItems
+    perl
   ];
 
   buildInputs = [
