From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quaver: init at 1.7.2.0
Date: Sat, 07 Mar 2026 21:56:06 +0000
Message-ID: <497714.patch.03a94c158b6f@nixpkgs.nixlore.dev>
In-Reply-To: <497714@nixpkgs.nixlore.dev>
References: <497714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497714/commits/03a94c158b6f312bb33dd08df09ab959d368af04
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/qu/quaver/deps.json           | 852 +++++++++++++++++++++
 pkgs/by-name/qu/quaver/package.nix         | 284 +++++++
 pkgs/by-name/qu/quaver/steam-appid.patch   |  17 +
 pkgs/by-name/qu/quaver/update.py           | 211 +++++
 pkgs/by-name/qu/quaver/writable-path.patch |  49 ++
 5 files changed, 1413 insertions(+)
 create mode 100644 pkgs/by-name/qu/quaver/deps.json
 create mode 100644 pkgs/by-name/qu/quaver/package.nix
 create mode 100644 pkgs/by-name/qu/quaver/steam-appid.patch
 create mode 100755 pkgs/by-name/qu/quaver/update.py
 create mode 100644 pkgs/by-name/qu/quaver/writable-path.patch

diff --git a/pkgs/by-name/qu/quaver/deps.json b/pkgs/by-name/qu/quaver/deps.json
new file mode 100644
index 000000000000..35a7131b8afa
--- /dev/null
+++ b/pkgs/by-name/qu/quaver/deps.json
@@ -0,0 +1,852 @@
+[
+  {
+    "pname": "Autofac",
+    "version": "5.2.0",
+    "hash": "sha256-mRh6sy22VwTrE27MBDtSfExQOkmUkVTHYxVQ663Qs3s="
+  },
+  {
+    "pname": "Cyotek.Drawing.BitmapFont",
+    "version": "2.0.4",
+    "hash": "sha256-LiL8navL7WgykWDKY8OWZ7m0EcvYbIXn9l86rBOmwBI="
+  },
+  {
+    "pname": "DeepCloner",
+    "version": "0.10.4",
+    "hash": "sha256-MGIPUQtxp3NmOV5hCdC8dLYIJjkmMrEhPVOv2FnFXl0="
+  },
+  {
+    "pname": "DiscordRichPresence",
+    "version": "1.6.1.70",
+    "hash": "sha256-uXTNIWfZU7Gf/JpXQ5ufKA3SQdXYSkg3yLm5yCrBDd8="
+  },
+  {
+    "pname": "Emik.Rubbish",
+    "version": "1.1.0",
+    "hash": "sha256-K1Yl6yC6LNqpiFb5Pf0psu/9Ep1w9wCH5dcrkjb/Z0w="
+  },
+  {
+    "pname": "FontStashSharp.Base",
+    "version": "1.1.9",
+    "hash": "sha256-Fd9Cc9twPi2xZfISlvoKSknlChW2Aqdoj0DVskPMoek="
+  },
+  {
+    "pname": "FontStashSharp.MonoGame",
+    "version": "1.3.7",
+    "hash": "sha256-JqWyAnv+fW8LAeFQCiHvjNhuvxVBYHH2DiQnQW5+ZwE="
+  },
+  {
+    "pname": "FontStashSharp.Rasterizers.StbTrueTypeSharp",
+    "version": "1.1.9",
+    "hash": "sha256-qJ7HevnWeajxKvjjw0OkkKjBrtd76VfP8r6Hj9WKZz4="
+  },
+  {
+    "pname": "HoLLy.osu.DatabaseReader",
+    "version": "2.1.0",
+    "hash": "sha256-jmTbxnskkxjwcR0iC7Alol/sd8/clNVgqtiuLOaQS2E="
+  },
+  {
+    "pname": "HoLLy.osu.DatabaseReader",
+    "version": "3.2.0",
+    "hash": "sha256-PW955A9P334BXsNKThRKhi6tOWr6BM8sQmBKVqjEVvE="
+  },
+  {
+    "pname": "ImGui.NET",
+    "version": "1.91.0.1",
+    "hash": "sha256-9o1Q/Y1mOtd8BBVou9i/RrWY/jS+Cfjkqgd4fDimmkg="
+  },
+  {
+    "pname": "IniFileParserStandard",
+    "version": "1.0.1",
+    "hash": "sha256-339nkX2ojv/CkUUwb5S0abD0jEZDi6ja6M+FQBTRUsM="
+  },
+  {
+    "pname": "ManagedBass",
+    "version": "3.1.1",
+    "hash": "sha256-JhcmZiLchAQXrFG6+ye/w3W4IG6f63K/hH+fAWNM90I="
+  },
+  {
+    "pname": "ManagedBass.Fx",
+    "version": "3.1.1",
+    "hash": "sha256-AJHXB/q9CtEPw9JVlX0ZhOju5gi+Dm3ftUURaYGvq6E="
+  },
+  {
+    "pname": "Microsoft.CSharp",
+    "version": "4.7.0",
+    "hash": "sha256-Enknv2RsFF68lEPdrf5M+BpV1kHoLTVRApKUwuk/pj0="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "1.1.0",
+    "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "2.0.0",
+    "hash": "sha256-IEvBk6wUXSdyCnkj6tHahOJv290tVVT8tyemYcR0Yro="
+  },
+  {
+    "pname": "Microsoft.NETCore.Targets",
+    "version": "1.1.0",
+    "hash": "sha256-0AqQ2gMS8iNlYkrD+BxtIg7cXMnr9xZHtKAuN4bjfaQ="
+  },
+  {
+    "pname": "Microsoft.Win32.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-mBNDmPXNTW54XLnPAUwBRvkIORFM7/j0D0I2SyQPDEg="
+  },
+  {
+    "pname": "Microsoft.Win32.Registry",
+    "version": "4.6.0-preview7.19362.9",
+    "hash": "sha256-1D0RhnLKpWfiSdKzQ6qulOPdXmjPrs8v0EMpM34ojwQ="
+  },
+  {
+    "pname": "Microsoft.Win32.Registry",
+    "version": "4.7.0",
+    "hash": "sha256-+jWCwRqU/J/jLdQKDFm93WfIDrDMXMJ984UevaQMoi8="
+  },
+  {
+    "pname": "Microsoft.Win32.SystemEvents",
+    "version": "4.5.0",
+    "hash": "sha256-WFqy842DMQG4W1H2ewXWflfBJ+lQf/LwP0KI4OfY0zo="
+  },
+  {
+    "pname": "MonoGame.Extended",
+    "version": "1.1.0",
+    "hash": "sha256-Mw71UmefMDC4YLAl1NW4oHXy0FZhV8YU5H8p+s71tv8="
+  },
+  {
+    "pname": "MonoGame.Extended",
+    "version": "3.8.0",
+    "hash": "sha256-vNc6jCuwClBbs8AVPkK4u+NEzIWUR6ysaTwk0MY383U="
+  },
+  {
+    "pname": "MonoGame.Extended.Content.Pipeline",
+    "version": "3.8.0",
+    "hash": "sha256-9nBr52XxFigJWxyFNldMuKQii3Q41EujdykNQ2pIcYw="
+  },
+  {
+    "pname": "MonoGame.Extended.Graphics",
+    "version": "3.8.0",
+    "hash": "sha256-0RXdo02CQS40X9c+YRZxJE+gaxnV6/BT21XoBldTRE4="
+  },
+  {
+    "pname": "MonoGame.Extended.Tiled",
+    "version": "3.8.0",
+    "hash": "sha256-1eX7Kr9t87un5OIB0DWYZOsEMwMagzHZlS8jr+jhP14="
+  },
+  {
+    "pname": "MoonSharp",
+    "version": "2.0.0",
+    "hash": "sha256-a+hxocMLNlA5AHN9CyxcdplCKGpuhl2WoqaRLKRa4GA="
+  },
+  {
+    "pname": "morelinq",
+    "version": "3.3.2",
+    "hash": "sha256-RAWERQ0JN/K/cf84wwlUhvGShTQj9LAXhJiLMRIMmcg="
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
+    "pname": "NETStandard.Library.Ref",
+    "version": "2.1.0",
+    "hash": "sha256-Ruovy9EKgXaFuFr3zgw5fRKUS9yBIJ4nLeHgXv0zx4o="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "11.0.2",
+    "hash": "sha256-YhlAbGfwoxQzxb3Hef4iyV9eGdPQJJNd2GgSR0jsBJ0="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "12.0.3",
+    "hash": "sha256-PSHK+Qn52ytdEySdZyjCUGxV5y4hI/vir2WgVsCgv50="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.1",
+    "hash": "sha256-K2tSVW4n4beRPzPu3rlVaBEMdGvWSv/3Q1fxaDh4Mjo="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.3",
+    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
+  },
+  {
+    "pname": "osu.Shared",
+    "version": "1.0.2",
+    "hash": "sha256-1V7Tc2HbgnWaYJFqx0lh1efu4Gbb06qaOQc58ITVYYc="
+  },
+  {
+    "pname": "osu.Shared",
+    "version": "1.0.3",
+    "hash": "sha256-U3mcqLvWLanSpviw3pRzbQhzxWjs5p/KgaXPoZSObBc="
+  },
+  {
+    "pname": "RestSharp",
+    "version": "106.12.0",
+    "hash": "sha256-NGzveByJvCRtHlI2C8d/mLs3akyMm77NER8TUG6HiD4="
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
+    "pname": "runtime.fedora.23-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-qeSqaUI80+lqw5MK4vMpmO0CZaqrmYktwp6L+vQAb0I="
+  },
+  {
+    "pname": "runtime.fedora.24-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-SrHqT9wrCBsxILWtaJgGKd6Odmxm8/Mh7Kh0CUkZVzA="
+  },
+  {
+    "pname": "runtime.native.System",
+    "version": "4.3.0",
+    "hash": "sha256-ZBZaodnjvLXATWpXXakFgcy6P+gjhshFXmglrL5xD5Y="
+  },
+  {
+    "pname": "runtime.native.System.IO.Compression",
+    "version": "4.3.0",
+    "hash": "sha256-DWnXs4vlKoU6WxxvCArTJupV6sX3iBbZh8SbqfHace8="
+  },
+  {
+    "pname": "runtime.native.System.Net.Http",
+    "version": "4.3.0",
+    "hash": "sha256-c556PyheRwpYhweBjSfIwEyZHnAUB8jWioyKEcp/2dg="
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
+    "pname": "runtime.opensuse.13.2-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-wyv00gdlqf8ckxEdV7E+Ql9hJIoPcmYEuyeWb5Oz3mM="
+  },
+  {
+    "pname": "runtime.opensuse.42.1-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-zi+b4sCFrA9QBiSGDD7xPV27r3iHGlV99gpyVUjRmc4="
+  },
+  {
+    "pname": "runtime.osx.10.10-x64.CoreCompat.System.Drawing",
+    "version": "6.0.5.128",
+    "hash": "sha256-upmM1/1NGfoBrpNfbaAxFBqqDo+vQ5eDkA/WlxUcXdg="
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
+    "pname": "runtime.rhel.7-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-VsP72GVveWnGUvS/vjOQLv1U80H2K8nZ4fDAmI61Hm4="
+  },
+  {
+    "pname": "runtime.ubuntu.14.04-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-4yKGa/IrNCKuQ3zaDzILdNPD32bNdy6xr5gdJigyF5g="
+  },
+  {
+    "pname": "runtime.ubuntu.16.04-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-HmdJhhRsiVoOOCcUvAwdjpMRiyuSwdcgEv2j9hxi+Zc="
+  },
+  {
+    "pname": "runtime.ubuntu.16.10-x64.runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-pVFUKuPPIx0edQKjzRon3zKq8zhzHEzko/lc01V/jdw="
+  },
+  {
+    "pname": "runtime.unix.Microsoft.Win32.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-LZb23lRXzr26tRS5aA0xyB08JxiblPDoA7HBvn6awXg="
+  },
+  {
+    "pname": "runtime.unix.System.Console",
+    "version": "4.3.0",
+    "hash": "sha256-AHkdKShTRHttqfMjmi+lPpTuCrM5vd/WRy6Kbtie190="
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
+    "pname": "SharpCompress",
+    "version": "0.22.0",
+    "hash": "sha256-jGM+uio6Pm+Nz8Zv28huXvD42u+BMpZocDR+J7BEgZs="
+  },
+  {
+    "pname": "SixLabors.ImageSharp",
+    "version": "2.1.10",
+    "hash": "sha256-nmvI1fZtimtmiitXBQJhYXHsYM8IGjEMxlKcsaORC3Y="
+  },
+  {
+    "pname": "SixLabors.ImageSharp",
+    "version": "2.1.8",
+    "hash": "sha256-5cBdYmF8I1TVi6VSXhMCYja7XTnosLaaYxYzldxHMxE="
+  },
+  {
+    "pname": "sqlite-net-pcl",
+    "version": "1.5.231",
+    "hash": "sha256-A/H9eDrLEwUyYNq5xu6Zu2gTW0xqBTUuxROFTIFlhBQ="
+  },
+  {
+    "pname": "sqlite-net-pcl",
+    "version": "1.8.116",
+    "hash": "sha256-XlD0ycLkpMeFkZ9NCktC2ldYzD2NyJarSv5h6e4gekA="
+  },
+  {
+    "pname": "SQLitePCLRaw.bundle_green",
+    "version": "1.1.11",
+    "hash": "sha256-FwVOtITubhwcUQXSLs8Wm7wjMFxjYgoo9lhHomm3IMg="
+  },
+  {
+    "pname": "SQLitePCLRaw.bundle_green",
+    "version": "2.0.4",
+    "hash": "sha256-QjDI47nPUXx75rMABeSYefB6gw6xgrgTjYY6Uq/1J4U="
+  },
+  {
+    "pname": "SQLitePCLRaw.bundle_green",
+    "version": "2.0.6",
+    "hash": "sha256-2WyIU7Sm5rzAaT7EoYd6pOe+tK3ni7FMCsWQFs+VXfw="
+  },
+  {
+    "pname": "SQLitePCLRaw.core",
+    "version": "1.1.11",
+    "hash": "sha256-qLhyW1lExdMcSjcwU1VR1M5Cufyj9WkeBIFPPz5qmIM="
+  },
+  {
+    "pname": "SQLitePCLRaw.core",
+    "version": "2.0.6",
+    "hash": "sha256-MXi9UEga37dJyFuMg0AVt8enKdr54KlOFT/ssMHzkfA="
+  },
+  {
+    "pname": "SQLitePCLRaw.lib.e_sqlite3",
+    "version": "2.0.6",
+    "hash": "sha256-o68At523MDwLEuRxjM+4EiydK4ITSFyc9R0zGmBGZ5g="
+  },
+  {
+    "pname": "SQLitePCLRaw.provider.e_sqlite3",
+    "version": "2.0.6",
+    "hash": "sha256-308v2h3rvcPSsR9F+yFdJC1QEHgOQtuVxTMs5j3ODzI="
+  },
+  {
+    "pname": "StbImageSharp",
+    "version": "2.27.14",
+    "hash": "sha256-JR9DJ5YR3XioQDqM0ceRgMaYU2WNUVbMaP9crDLugnk="
+  },
+  {
+    "pname": "StbTrueTypeSharp",
+    "version": "1.26.12",
+    "hash": "sha256-Hau6dELqN1z4+9JbUCwi72C1pJ4TV7arop6BmQnRksw="
+  },
+  {
+    "pname": "Steamworks.NET.AnyCPU",
+    "version": "2026.164.0",
+    "hash": "sha256-eZZY9GNr+5xq3xe9uoK/vRnAt9gmbG+m2jMbsfJ49DU="
+  },
+  {
+    "pname": "System.AppContext",
+    "version": "4.3.0",
+    "hash": "sha256-yg95LNQOwFlA1tWxXdQkVyJqT4AnoDc+ACmrNvzGiZg="
+  },
+  {
+    "pname": "System.Buffers",
+    "version": "4.3.0",
+    "hash": "sha256-XqZWb4Kd04960h4U9seivjKseGA/YEIpdplfHYHQ9jk="
+  },
+  {
+    "pname": "System.Buffers",
+    "version": "4.5.1",
+    "hash": "sha256-wws90sfi9M7kuCPWkv1CEYMJtCqx9QB/kj0ymlsNaxI="
+  },
+  {
+    "pname": "System.Collections",
+    "version": "4.3.0",
+    "hash": "sha256-afY7VUtD6w/5mYqrce8kQrvDIfS2GXDINDh73IjxJKc="
+  },
+  {
+    "pname": "System.Collections.Concurrent",
+    "version": "4.3.0",
+    "hash": "sha256-KMY5DfJnDeIsa13DpqvyN8NkReZEMAFnlmNglVoFIXI="
+  },
+  {
+    "pname": "System.Console",
+    "version": "4.3.0",
+    "hash": "sha256-Xh3PPBZr0pDbDaK8AEHbdGz7ePK6Yi1ZyRWI1JM6mbo="
+  },
+  {
+    "pname": "System.Diagnostics.Debug",
+    "version": "4.3.0",
+    "hash": "sha256-fkA79SjPbSeiEcrbbUsb70u9B7wqbsdM9s1LnoKj0gM="
+  },
+  {
+    "pname": "System.Diagnostics.DiagnosticSource",
+    "version": "4.3.0",
+    "hash": "sha256-OFJRb0ygep0Z3yDBLwAgM/Tkfs4JCDtsNhwDH9cd1Xw="
+  },
+  {
+    "pname": "System.Diagnostics.Tools",
+    "version": "4.3.0",
+    "hash": "sha256-gVOv1SK6Ape0FQhCVlNOd9cvQKBvMxRX9K0JPVi8w0Y="
+  },
+  {
+    "pname": "System.Diagnostics.Tracing",
+    "version": "4.3.0",
+    "hash": "sha256-hCETZpHHGVhPYvb4C0fh4zs+8zv4GPoixagkLZjpa9Q="
+  },
+  {
+    "pname": "System.Drawing.Common",
+    "version": "4.5.0",
+    "hash": "sha256-DLYGJraIfSj0Zmpi2H5Am2AsZ+kP5UVGdjakqj9Q2E4="
+  },
+  {
+    "pname": "System.Globalization",
+    "version": "4.3.0",
+    "hash": "sha256-caL0pRmFSEsaoeZeWN5BTQtGrAtaQPwFi8YOZPZG5rI="
+  },
+  {
+    "pname": "System.Globalization.Calendars",
+    "version": "4.3.0",
+    "hash": "sha256-uNOD0EOVFgnS2fMKvMiEtI9aOw00+Pfy/H+qucAQlPc="
+  },
+  {
+    "pname": "System.Globalization.Extensions",
+    "version": "4.3.0",
+    "hash": "sha256-mmJWA27T0GRVuFP9/sj+4TrR4GJWrzNIk2PDrbr7RQk="
+  },
+  {
+    "pname": "System.IO",
+    "version": "4.3.0",
+    "hash": "sha256-ruynQHekFP5wPrDiVyhNiRIXeZ/I9NpjK5pU+HPDiRY="
+  },
+  {
+    "pname": "System.IO.Compression",
+    "version": "4.3.0",
+    "hash": "sha256-f5PrQlQgj5Xj2ZnHxXW8XiOivaBvfqDao9Sb6AVinyA="
+  },
+  {
+    "pname": "System.IO.Compression.ZipFile",
+    "version": "4.3.0",
+    "hash": "sha256-WQl+JgWs+GaRMeiahTFUbrhlXIHapzcpTFXbRvAtvvs="
+  },
+  {
+    "pname": "System.IO.FileSystem",
+    "version": "4.3.0",
+    "hash": "sha256-vNIYnvlayuVj0WfRfYKpDrhDptlhp1pN8CYmlVd2TXw="
+  },
+  {
+    "pname": "System.IO.FileSystem.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-LMnfg8Vwavs9cMnq9nNH8IWtAtSfk0/Fy4s4Rt9r1kg="
+  },
+  {
+    "pname": "System.Linq",
+    "version": "4.3.0",
+    "hash": "sha256-R5uiSL3l6a3XrXSSL6jz+q/PcyVQzEAByiuXZNSqD/A="
+  },
+  {
+    "pname": "System.Linq.Expressions",
+    "version": "4.3.0",
+    "hash": "sha256-+3pvhZY7rip8HCbfdULzjlC9FPZFpYoQxhkcuFm2wk8="
+  },
+  {
+    "pname": "System.Memory",
+    "version": "4.5.4",
+    "hash": "sha256-3sCEfzO4gj5CYGctl9ZXQRRhwAraMQfse7yzKoRe65E="
+  },
+  {
+    "pname": "System.Net.Http",
+    "version": "4.3.0",
+    "hash": "sha256-UoBB7WPDp2Bne/fwxKF0nE8grJ6FzTMXdT/jfsphj8Q="
+  },
+  {
+    "pname": "System.Net.NameResolution",
+    "version": "4.3.0",
+    "hash": "sha256-eGZwCBExWsnirWBHyp2sSSSXp6g7I6v53qNmwPgtJ5c="
+  },
+  {
+    "pname": "System.Net.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-MY7Z6vOtFMbEKaLW9nOSZeAjcWpwCtdO7/W1mkGZBzE="
+  },
+  {
+    "pname": "System.Net.Sockets",
+    "version": "4.3.0",
+    "hash": "sha256-il7dr5VT/QWDg/0cuh+4Es2u8LY//+qqiY9BZmYxSus="
+  },
+  {
+    "pname": "System.Numerics.Vectors",
+    "version": "4.4.0",
+    "hash": "sha256-auXQK2flL/JpnB/rEcAcUm4vYMCYMEMiWOCAlIaqu2U="
+  },
+  {
+    "pname": "System.Numerics.Vectors",
+    "version": "4.5.0",
+    "hash": "sha256-qdSTIFgf2htPS+YhLGjAGiLN8igCYJnCCo6r78+Q+c8="
+  },
+  {
+    "pname": "System.ObjectModel",
+    "version": "4.3.0",
+    "hash": "sha256-gtmRkWP2Kwr3nHtDh0yYtce38z1wrGzb6fjm4v8wN6Q="
+  },
+  {
+    "pname": "System.Private.Uri",
+    "version": "4.3.0",
+    "hash": "sha256-fVfgcoP4AVN1E5wHZbKBIOPYZ/xBeSIdsNF+bdukIRM="
+  },
+  {
+    "pname": "System.Reflection",
+    "version": "4.3.0",
+    "hash": "sha256-NQSZRpZLvtPWDlvmMIdGxcVuyUnw92ZURo0hXsEshXY="
+  },
+  {
+    "pname": "System.Reflection.Emit",
+    "version": "4.3.0",
+    "hash": "sha256-5LhkDmhy2FkSxulXR+bsTtMzdU3VyyuZzsxp7/DwyIU="
+  },
+  {
+    "pname": "System.Reflection.Emit.ILGeneration",
+    "version": "4.3.0",
+    "hash": "sha256-mKRknEHNls4gkRwrEgi39B+vSaAz/Gt3IALtS98xNnA="
+  },
+  {
+    "pname": "System.Reflection.Emit.Lightweight",
+    "version": "4.3.0",
+    "hash": "sha256-rKx4a9yZKcajloSZHr4CKTVJ6Vjh95ni+zszPxWjh2I="
+  },
+  {
+    "pname": "System.Reflection.Extensions",
+    "version": "4.3.0",
+    "hash": "sha256-mMOCYzUenjd4rWIfq7zIX9PFYk/daUyF0A8l1hbydAk="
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
+    "pname": "System.Resources.ResourceManager",
+    "version": "4.3.0",
+    "hash": "sha256-idiOD93xbbrbwwSnD4mORA9RYi/D/U48eRUsn/WnWGo="
+  },
+  {
+    "pname": "System.Runtime",
+    "version": "4.3.0",
+    "hash": "sha256-51813WXpBIsuA6fUtE5XaRQjcWdQ2/lmEokJt97u0Rg="
+  },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "4.5.3",
+    "hash": "sha256-lnZMUqRO4RYRUeSO8HSJ9yBHqFHLVbmenwHWkIU20ak="
+  },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "5.0.0",
+    "hash": "sha256-neARSpLPUzPxEKhJRwoBzhPxK+cKIitLx7WBYncsYgo="
+  },
+  {
+    "pname": "System.Runtime.Extensions",
+    "version": "4.3.0",
+    "hash": "sha256-wLDHmozr84v1W2zYCWYxxj0FR0JDYHSVRaRuDm0bd/o="
+  },
+  {
+    "pname": "System.Runtime.Handles",
+    "version": "4.3.0",
+    "hash": "sha256-KJ5aXoGpB56Y6+iepBkdpx/AfaJDAitx4vrkLqR7gms="
+  },
+  {
+    "pname": "System.Runtime.InteropServices",
+    "version": "4.3.0",
+    "hash": "sha256-8sDH+WUJfCR+7e4nfpftj/+lstEiZixWUBueR2zmHgI="
+  },
+  {
+    "pname": "System.Runtime.InteropServices.RuntimeInformation",
+    "version": "4.3.0",
+    "hash": "sha256-MYpl6/ZyC6hjmzWRIe+iDoldOMW1mfbwXsduAnXIKGA="
+  },
+  {
+    "pname": "System.Runtime.Numerics",
+    "version": "4.3.0",
+    "hash": "sha256-P5jHCgMbgFMYiONvzmaKFeOqcAIDPu/U8bOVrNPYKqc="
+  },
+  {
+    "pname": "System.Security.Claims",
+    "version": "4.3.0",
+    "hash": "sha256-Fua/rDwAqq4UByRVomAxMPmDBGd5eImRqHVQIeSxbks="
+  },
+  {
+    "pname": "System.Security.Cryptography.Algorithms",
+    "version": "4.3.0",
+    "hash": "sha256-tAJvNSlczYBJ3Ed24Ae27a55tq/n4D3fubNQdwcKWA8="
+  },
+  {
+    "pname": "System.Security.Cryptography.Cng",
+    "version": "4.3.0",
+    "hash": "sha256-u17vy6wNhqok91SrVLno2M1EzLHZm6VMca85xbVChsw="
+  },
+  {
+    "pname": "System.Security.Cryptography.Csp",
+    "version": "4.3.0",
+    "hash": "sha256-oefdTU/Z2PWU9nlat8uiRDGq/PGZoSPRgkML11pmvPQ="
+  },
+  {
+    "pname": "System.Security.Cryptography.Encoding",
+    "version": "4.3.0",
+    "hash": "sha256-Yuge89N6M+NcblcvXMeyHZ6kZDfwBv3LPMDiF8HhJss="
+  },
+  {
+    "pname": "System.Security.Cryptography.OpenSsl",
+    "version": "4.3.0",
+    "hash": "sha256-DL+D2sc2JrQiB4oAcUggTFyD8w3aLEjJfod5JPe+Oz4="
+  },
+  {
+    "pname": "System.Security.Cryptography.Primitives",
+    "version": "4.3.0",
+    "hash": "sha256-fnFi7B3SnVj5a+BbgXnbjnGNvWrCEU6Hp/wjsjWz318="
+  },
+  {
+    "pname": "System.Security.Cryptography.X509Certificates",
+    "version": "4.3.0",
+    "hash": "sha256-MG3V/owDh273GCUPsGGraNwaVpcydupl3EtPXj6TVG0="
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
+    "pname": "System.Text.Encoding",
+    "version": "4.3.0",
+    "hash": "sha256-GctHVGLZAa/rqkBNhsBGnsiWdKyv6VDubYpGkuOkBLg="
+  },
+  {
+    "pname": "System.Text.Encoding.CodePages",
+    "version": "5.0.0",
+    "hash": "sha256-YJ5jJqkVPp+6fEzSXOmw1sNSdygB5Rx7TJ0TrNS/wq4="
+  },
+  {
+    "pname": "System.Text.Encoding.Extensions",
+    "version": "4.3.0",
+    "hash": "sha256-vufHXg8QAKxHlujPHHcrtGwAqFmsCD6HKjfDAiHyAYc="
+  },
+  {
+    "pname": "System.Text.RegularExpressions",
+    "version": "4.3.0",
+    "hash": "sha256-VLCk1D1kcN2wbAe3d0YQM/PqCsPHOuqlBY1yd2Yo+K0="
+  },
+  {
+    "pname": "System.Threading",
+    "version": "4.3.0",
+    "hash": "sha256-ZDQ3dR4pzVwmaqBg4hacZaVenQ/3yAF/uV7BXZXjiWc="
+  },
+  {
+    "pname": "System.Threading.Tasks",
+    "version": "4.3.0",
+    "hash": "sha256-Z5rXfJ1EXp3G32IKZGiZ6koMjRu0n8C1NGrwpdIen4w="
+  },
+  {
+    "pname": "System.Threading.Tasks.Extensions",
+    "version": "4.3.0",
+    "hash": "sha256-X2hQ5j+fxcmnm88Le/kSavjiGOmkcumBGTZKBLvorPc="
+  },
+  {
+    "pname": "System.Threading.ThreadPool",
+    "version": "4.3.0",
+    "hash": "sha256-wW0QdvssRoaOfQLazTGSnwYTurE4R8FxDx70pYkL+gg="
+  },
+  {
+    "pname": "System.Threading.Timer",
+    "version": "4.3.0",
+    "hash": "sha256-pmhslmhQhP32TWbBzoITLZ4BoORBqYk25OWbru04p9s="
+  },
+  {
+    "pname": "System.Xml.ReaderWriter",
+    "version": "4.3.0",
+    "hash": "sha256-QQ8KgU0lu4F5Unh+TbechO//zaAGZ4MfgvW72Cn1hzA="
+  },
+  {
+    "pname": "System.Xml.XDocument",
+    "version": "4.3.0",
+    "hash": "sha256-rWtdcmcuElNOSzCehflyKwHkDRpiOhJJs8CeQ0l1CCI="
+  },
+  {
+    "pname": "taglib-sharp-netstandard2.0",
+    "version": "2.1.0",
+    "hash": "sha256-RRpYKp2eG1GKCYGNsyylUhSBRzfbNz1sWhG1sYFkisM="
+  },
+  {
+    "pname": "Tmds.DBus.Protocol",
+    "version": "0.18.0",
+    "hash": "sha256-u5bRK7XbxU/NdMu8PZqxb3fmRdPTbimQ/YIe5/scPOo="
+  },
+  {
+    "pname": "UniversalThreadManagement",
+    "version": "0.1.0",
+    "hash": "sha256-yBtWfsF4MVUos4jfZj5ZXY7lCI043xKeU+9ngb5OiHQ="
+  },
+  {
+    "pname": "WilliamQiufeng.SearchParser",
+    "version": "0.2.6-beta.1",
+    "hash": "sha256-SG+gnXmkYg2Uh/hZxXndGCjpxRZn+Pv7BZcdMl+hurQ="
+  },
+  {
+    "pname": "YamlDotNet",
+    "version": "5.1.0",
+    "hash": "sha256-0W+ynJPqMCQeshtfs/3GfYW78ACNuVUupLPGx3Gj6b8="
+  },
+  {
+    "pname": "z440.atl.core",
+    "version": "3.18.0",
+    "hash": "sha256-aFbCJN8SrnyCgqMnp8xa7ZzS81Q1cgc8TUK83nTLL4g="
+  },
+  {
+    "pname": "ZetaIpc",
+    "version": "1.0.0.9",
+    "hash": "sha256-OnFWCIfKCmqQYOSEYb2ivaF25bzk6HsAW6LTpK1Ariw="
+  }
+]
diff --git a/pkgs/by-name/qu/quaver/package.nix b/pkgs/by-name/qu/quaver/package.nix
new file mode 100644
index 000000000000..b925ec49ce26
--- /dev/null
+++ b/pkgs/by-name/qu/quaver/package.nix
@@ -0,0 +1,284 @@
+{
+  lib,
+  stdenv,
+  buildDotnetModule,
+  fetchFromGitHub,
+  dotnetCorePackages,
+  copyDesktopItems,
+  makeDesktopItem,
+  imagemagick,
+  cimgui,
+  libsteam_api,
+  sqlite,
+  libbass,
+  libbass_fx,
+  SDL2,
+  libgdiplus,
+  openal,
+  desktopToDarwinBundle,
+  xmlstarlet,
+  autoPatchelfHook,
+  useBundledSteamworks ? true,
+}:
+
+buildDotnetModule (finalAttrs: {
+  pname = "quaver";
+  version = "1.7.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Quaver";
+    repo = "Quaver";
+    tag = finalAttrs.version;
+    # not using fetchSubmodules = true because the optional Quaver.Server.Client submodule is private
+    postCheckout = ''
+      submodules=()
+      while read -r moduleKey modulePath; do
+        if [[ "$modulePath" != Quaver.Server.Client ]]; then
+          submodules+=("$modulePath")
+        fi
+      done < <(git -C "$out" config --file "$out/.gitmodules" --get-regexp 'submodule\..*\.path')
+      if (( ''${#submodules[@]} )); then
+        git -C "$out" submodule update --init --recursive --checkout -j ''${NIX_BUILD_CORES:-1} --progress --depth 1 -- \
+          "''${submodules[@]}"
+      fi
+    '';
+    hash = "sha256-zXkhlLzfVUO4sF6BHNZIX8IFSS0E4CuleqAmMAYbeyE=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  patches = [
+    # Put data in a writable location (~/.local/share) instead of the installation directory
+    # https://github.com/Quaver/Wobble/pull/171
+    ./writable-path.patch
+
+    # Tell Steamworks API the app id by steam_appid.txt
+    ./steam-appid.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace Quaver/Quaver.csproj Quaver.Shared/Quaver.Shared.csproj \
+      Wobble/Wobble/Wobble.csproj Wobble/Wobble.Extended/Wobble.Extended.csproj \
+      --replace-fail '>net8.0<' '>net10.0<'
+
+    # Native libraries are supplied by Nixpkgs.
+    substituteInPlace Quaver/Program.cs Wobble/Wobble/WobbleGame.cs \
+      --replace-fail 'NativeAssemblies.Copy();' ""
+    rm -r Wobble/Wobble/{x64,x86}
+    rm Wobble/Wobble/*.dylib
+    rm Quaver.Shared/{steam_api.dll,steam_api64.dll,steam_api.lib,steam_api64.lib}
+    ${lib.optionalString (!useBundledSteamworks) "rm Quaver.Shared/libsteam_api.{so,dylib}"}
+
+    rm Wobble/MonoGame.Framework.dll
+    ln -s ${finalAttrs.passthru.monogame}/lib/monogame-quaver/MonoGame.Framework.dll Wobble/MonoGame.Framework.dll
+
+    # Have to set this because we set versionForDotnet="" in preBuild
+    substituteInPlace Quaver/Quaver.csproj --replace-fail '<Version>0.0.0</Version>' '<Version>${finalAttrs.version}</Version>'
+  '';
+
+  nativeBuildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux (
+      [
+        copyDesktopItems
+        imagemagick
+      ]
+      ++ lib.optional useBundledSteamworks autoPatchelfHook
+    )
+    ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
+
+  projectFile = "Quaver/Quaver.csproj";
+  nugetDeps = ./deps.json;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+
+  preBuild = ''
+    # Otherwise the assembly version of MonoGame.Framework.dll will be incorrect.
+    versionForDotnet=
+  '';
+
+  executables = [ "Quaver" ];
+
+  runtimeDeps = [
+    finalAttrs.passthru.cimgui
+    libbass
+    libbass_fx
+    SDL2
+    libgdiplus
+    openal
+  ]
+  ++ lib.optional (!useBundledSteamworks) libsteam_api;
+
+  # buildDotnetModule only sets LD_LIBRARY_PATH for runtimeDeps
+  # https://github.com/NixOS/nixpkgs/issues/530072#issuecomment-4929467982
+  makeWrapperArgs = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--prefix"
+    "DYLD_LIBRARY_PATH"
+    ":"
+    "${placeholder "out"}/lib/quaver:${lib.makeLibraryPath finalAttrs.runtimeDeps}"
+  ];
+
+  postInstall = ''
+    # Remove native assets copied from NuGet and use the packaged libraries instead.
+    for lib in $out/lib/quaver/*${stdenv.hostPlatform.extensions.sharedLibrary}; do
+      if [[ $lib != $out/lib/quaver/libsteam_api${stdenv.hostPlatform.extensions.sharedLibrary} ]]; then
+        rm $lib
+      fi
+    done
+    rm $out/lib/quaver/quaver.sh
+
+    # Replace bundled libcimgui
+    ln -s ${lib.getLib finalAttrs.passthru.cimgui}/lib/libcimgui${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/quaver/
+
+    ${lib.optionalString (!useBundledSteamworks) ''
+      # Replace bundled libsteam_api
+      rm $out/lib/quaver/libsteam_api${stdenv.hostPlatform.extensions.sharedLibrary}
+      ln -s ${lib.getLib libsteam_api}/lib/libsteam_api${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/quaver/
+    ''}
+
+    # Replace bundled MonoGame
+    rm $out/lib/quaver/MonoGame.Framework.dll
+    ln -s ${finalAttrs.passthru.monogame}/lib/monogame-quaver/MonoGame.Framework.dll $out/lib/quaver/
+
+    # SQLitePCLRaw uses the e_sqlite3 name for the standard SQLite API.
+    ln -s ${lib.getLib sqlite}/lib/libsqlite3${stdenv.hostPlatform.extensions.sharedLibrary} \
+      $out/lib/quaver/libe_sqlite3${stdenv.hostPlatform.extensions.sharedLibrary}
+
+    install -Dm644 LICENSE $out/share/doc/quaver/LICENSE
+    install -Dm644 Wobble/LICENSE $out/share/doc/quaver/LICENSE-Wobble
+    install -Dm644 ${finalAttrs.passthru.monogame}/share/doc/monogame-quaver/LICENSE.txt $out/share/doc/quaver/LICENSE-MonoGame.txt
+    install -Dm644 Quaver.Resources/LICENSE.md $out/share/doc/quaver/LICENSE-assets.md
+
+    for size in 16 32 48 64 128 256 512; do
+      mkdir -p $out/share/icons/hicolor/''${size}x$size/apps
+      magick Quaver/Icon.bmp -background none -gravity center \
+        -extent "%[fx:w>h?w:h]x%[fx:w>h?w:h]" -resize ''${size}x$size \
+        $out/share/icons/hicolor/''${size}x$size/apps/quaver.png
+    done
+  '';
+
+  dontAutoPatchelf = true;
+
+  postFixup =
+    lib.optionalString (stdenv.hostPlatform.isLinux && useBundledSteamworks) ''
+      autoPatchelf $out/lib/quaver/libsteam_api.so
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # MonoGame looks for the SDL2 name used by upstream's macOS builds.
+      ln -s ${lib.getLib SDL2}/lib/libSDL2.dylib $out/lib/quaver/libSDL2-2.0.0.dylib
+    '';
+
+  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
+    (makeDesktopItem {
+      name = "quaver";
+      exec = "Quaver %U";
+      comment = "Community-driven and open-source competitive vertical scrolling rhythm game";
+      icon = "quaver";
+      desktopName = "Quaver";
+      categories = [
+        "Game"
+        "Music"
+      ];
+      mimeTypes = [ "x-scheme-handler/quaver" ];
+    })
+  ];
+
+  passthru = {
+    # The cimgui ABI must match Wobble's ImGui.NET dependency.
+    cimgui = cimgui.overrideAttrs {
+      version = "1.91.0";
+
+      src = fetchFromGitHub {
+        owner = "cimgui";
+        repo = "cimgui";
+        rev = "35a4e8f8932c6395156ffacee288b9c30e50cb63";
+        fetchSubmodules = true;
+        hash = "sha256-04WXNKKtisy69g+XjYQitIIW2SB7cKViwTRelIb9CkQ=";
+      };
+
+      passthru.updateScript = null;
+    };
+
+    # Quaver does not check out MonoGame's source; Wobble ships a prebuilt DLL.
+    monogame = buildDotnetModule {
+      pname = "monogame-quaver";
+      version = "3.8.0.1641";
+
+      src = fetchFromGitHub {
+        owner = "Quaver";
+        repo = "MonoGame";
+        rev = "46652b8315e688f9d38c8e0fbce83026d310a686";
+        # not using fetchSubmodules = true because the submodule ThirdParty/Dependencies contains prebuilt native libraries
+        postCheckout = ''
+          git -C $out submodule update --init --recursive --checkout -j ''${NIX_BUILD_CORES:-1} --progress --depth 1 -- \
+            ThirdParty/NVorbis ThirdParty/SDL_GameControllerDB \
+            ThirdParty/StbImageSharp ThirdParty/StbImageWriteSharp
+        '';
+        hash = "sha256-UHZipMLrh/7jTICHSc9cWzmG8Tc0KwTqkJrRo/t1bQI=";
+      };
+
+      __structuredAttrs = true;
+      strictDeps = true;
+
+      nativeBuildInputs = [ xmlstarlet ];
+
+      postPatch = ''
+        rm .config/dotnet-tools.json
+        substituteInPlace MonoGame.Framework/MonoGame.Framework.DesktopGL.csproj \
+          --replace-fail '<TargetFramework>netstandard2.0</TargetFramework>' '<TargetFramework>net10.0</TargetFramework>'
+        xmlstarlet ed --inplace \
+          --delete '//PackageReference[@Include="Microsoft.NETFramework.ReferenceAssemblies"]' \
+          --delete '//Content[contains(@Include, "Dependencies")]' \
+          MonoGame.Framework/MonoGame.Framework.DesktopGL.csproj
+      '';
+
+      projectFile = "MonoGame.Framework/MonoGame.Framework.DesktopGL.csproj";
+      nugetDeps = ./deps.json;
+      dotnet-sdk = dotnetCorePackages.sdk_10_0;
+      executables = [ ];
+      dontPublish = true;
+
+      installPhase = ''
+        runHook preInstall
+
+        install -Dm644 Artifacts/MonoGame.Framework/DesktopGL/Release/net10.0/$dotnetRuntimeIds/MonoGame.Framework.dll \
+          $out/lib/monogame-quaver/MonoGame.Framework.dll
+        install -Dm644 LICENSE.txt $out/share/doc/monogame-quaver/LICENSE.txt
+
+        runHook postInstall
+      '';
+
+      meta = {
+        description = "Quaver's fork of the MonoGame framework";
+        homepage = "https://github.com/Quaver/MonoGame";
+        license = lib.licenses.mspl;
+        inherit (finalAttrs.meta) maintainers platforms;
+      };
+    };
+
+    updateScript = ./update.py;
+  };
+
+  meta = {
+    description = "Community-driven competitive vertical scrolling rhythm game";
+    homepage = "https://quavergame.com";
+    changelog = "https://github.com/Quaver/Quaver/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      mpl20
+      mit # Wobble
+      mspl # MonoGame
+      cc-by-nc-40 # game assets
+      unfree # Quaver.Server.Client.dll
+    ];
+    sourceProvenance =
+      with lib.sourceTypes;
+      [
+        fromSource
+        binaryBytecode # NuGet dependencies and Quaver.Server.Client.dll
+      ]
+      ++ lib.optional useBundledSteamworks binaryNativeCode;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = lib.platforms.unix;
+    mainProgram = "Quaver";
+  };
+})
diff --git a/pkgs/by-name/qu/quaver/steam-appid.patch b/pkgs/by-name/qu/quaver/steam-appid.patch
new file mode 100644
index 000000000000..6f8721eb2311
--- /dev/null
+++ b/pkgs/by-name/qu/quaver/steam-appid.patch
@@ -0,0 +1,17 @@
+diff --git a/Quaver.Shared/Online/SteamManager.cs b/Quaver.Shared/Online/SteamManager.cs
+index e3dd2f594..4c2872576 100644
+--- a/Quaver.Shared/Online/SteamManager.cs
++++ b/Quaver.Shared/Online/SteamManager.cs
+@@ -104,10 +104,10 @@ namespace Quaver.Shared.Online
+                 Logger.Error(log, LogType.Runtime);
+                 throw new InvalidOperationException(log);
+             }
+-#if DEBUG
++
+             // Creates a file with the Steam Application Id, this is required for debugging
+             File.WriteAllText($"{Directory.GetCurrentDirectory()}/steam_appid.txt", ApplicationId.ToString());
+-#endif
++
+             // Make sure the game is started with Steam.
+             if (SteamAPI.RestartAppIfNecessary((AppId_t)ApplicationId))
+                 Environment.Exit(0);
diff --git a/pkgs/by-name/qu/quaver/update.py b/pkgs/by-name/qu/quaver/update.py
new file mode 100755
index 000000000000..262d7125bc3b
--- /dev/null
+++ b/pkgs/by-name/qu/quaver/update.py
@@ -0,0 +1,211 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p 'python3.withPackages (ps: [ ps.dnfile ])' common-updater-scripts nix
+
+import argparse
+import json
+import os
+import re
+import subprocess
+import sys
+import tempfile
+import urllib.request
+import xml.etree.ElementTree as ET
+from pathlib import Path
+
+import dnfile
+
+def output(*command):
+    return subprocess.check_output(command, text=True).strip()
+
+def run(*command):
+    subprocess.run(command, check=True, stdout=sys.stderr)
+
+def evaluate(attr):
+    return json.loads(output('nix-instantiate', '--eval', '--strict', '--json', '-A', attr))
+
+def download(url):
+    headers = {'User-Agent': 'nixpkgs-quaver-updater'}
+    if url.startswith('https://api.github.com/') and os.environ.get('GITHUB_TOKEN'):
+        headers['Authorization'] = f'Bearer {os.environ['GITHUB_TOKEN']}'
+    with urllib.request.urlopen(urllib.request.Request(url, headers=headers), timeout=60) as response:
+        return response.read()
+
+def github(path):
+    return json.loads(download(f'https://api.github.com/repos/{path}'))
+
+# Read MonoGame.Framework.dll to find version and rev:
+# Example of AssemblyInformationVersionAttribute is 3.8.0.1641+46652b8315e688f9d38c8e0fbce83026d310a686
+def monogame_version(path):
+    with dnfile.dnPE(str(path)) as assembly:
+        definition = assembly.net.mdtables.Assembly.rows[0]
+        version = '.'.join(
+            str(getattr(definition, field))
+            for field in ('MajorVersion', 'MinorVersion', 'BuildNumber', 'RevisionNumber')
+        )
+        for attribute in assembly.net.mdtables.CustomAttribute.rows:
+            if attribute.Parent.table.name != 'Assembly':
+                continue
+            constructor = attribute.Type.row
+            cls = getattr(getattr(constructor, 'Class', None), 'row', None)
+            if (
+                cls is None
+                or str(getattr(cls, 'TypeNamespace', '')) != 'System.Reflection'
+                or str(getattr(cls, 'TypeName', ''))
+                != 'AssemblyInformationalVersionAttribute'
+            ):
+                continue
+            blob = attribute.Value.value
+            if blob[:2] != b'\x01\x00':
+                raise ValueError('Invalid MonoGame AssemblyInformationalVersion attribute')
+            # ECMA-335 SerString: a compressed length followed by UTF-8 bytes.
+            first = blob[2]
+            if first < 0x80:
+                size, start = first, 3
+            elif first < 0xC0:
+                size, start = ((first & 0x3F) << 8) | blob[3], 4
+            elif first < 0xE0:
+                size, start = ((first & 0x1F) << 24) | int.from_bytes(blob[3:6], 'big'), 6
+            else:
+                raise ValueError('Invalid MonoGame informational version string')
+            informational = blob[start : start + size].decode('utf-8')
+            match = re.fullmatch(r'[^+]+\+([0-9a-f]{40})', informational)
+            if not match:
+                raise ValueError(f'MonoGame informational version has no full source revision: {informational}')
+            return version, match[1]
+    raise ValueError('MonoGame DLL has no AssemblyInformationalVersion attribute')
+
+# The version of cimgui is determined from the source code of the pinned version of ImGui.NET;
+# see the update script of cimgui for how the rev is determined from the version.
+def cimgui_version(source):
+    project = ET.parse(source / 'Wobble/Wobble/Wobble.csproj')
+    references = [node for node in project.iter('PackageReference') if node.get('Include') == 'ImGui.NET']
+    if len(references) != 1:
+        raise ValueError('Expected one ImGui.NET PackageReference in Wobble.csproj')
+    version = references[0].get('Version') or references[0].findtext('Version')
+    if not version or not re.fullmatch(r'\d+(?:\.\d+){2,3}', version):
+        raise ValueError(f'Unsupported ImGui.NET version: {version}')
+    # ImGui.NET's fourth version component is the managed binding revision.
+    native_tag = 'v' + '.'.join(version.split('.')[:3])
+    tree = github(f'ImGuiNET/ImGui.NET-nativebuild/git/trees/{native_tag}')['tree']
+    entries = [entry for entry in tree if entry['path'] == 'cimgui' and entry['type'] == 'commit']
+    if len(entries) != 1:
+        raise ValueError(f'No cimgui submodule in native build {native_tag}')
+    rev = entries[0]['sha']
+    header = download(f'https://raw.githubusercontent.com/cimgui/cimgui/{rev}/cimgui.h').decode()
+    match = re.search(r'^//based on imgui.h file version '([0-9]+(?:\.[0-9]+)*[a-z]?)'', header, re.MULTILINE)
+    if not match:
+        raise ValueError(f'Cannot determine the cimgui version for ImGui.NET {version}')
+    return match[1], rev
+
+def update_source(attr, version, rev, package_file):
+    old_version = evaluate(f'{attr}.version')
+    old_rev = evaluate(f'{attr}.src.rev')
+    if version == old_version and rev == old_rev:
+        return False
+    # overrideAttrs retains the original package's meta.position.
+    command = [
+        'update-source-version',
+        attr,
+        version,
+        '--ignore-same-version',
+        f'--file={package_file}',
+    ]
+    if rev != old_rev:
+        command.append(f'--rev={rev}')
+    run(*command)
+    return True
+
+def merge_dependencies(*groups):
+    merged = {}
+    for group in groups:
+        for package in group:
+            key = (package['pname'].lower(), package['version'])
+            if key in merged and merged[key]['hash'] != package['hash']:
+                raise ValueError(f'Conflicting NuGet hashes for {key}')
+            merged[key] = package
+    return [merged[key] for key in sorted(merged)]
+
+def write_dependencies(path, *groups):
+    path.write_text(json.dumps(merge_dependencies(*groups), indent=2) + '\n')
+
+def fetch_dependencies(attr, path):
+    script = output('nix-build', '--no-out-link', '-A', f'{attr}.fetch-deps')
+    run(script, str(path))
+    return json.loads(path.read_text())
+
+def main():
+    parser = argparse.ArgumentParser(description='Update Quaver and its pinned dependencies')
+    parser.add_argument('tag', nargs='?', help='release tag (default: latest stable release)')
+    parser.add_argument('--force', action='store_true', help='refresh NuGet dependencies even when pins are unchanged')
+    args = parser.parse_args()
+    os.environ.setdefault('NIXPKGS_ALLOW_UNFREE', '1')
+    attr = os.environ.get('UPDATE_NIX_ATTR_PATH', 'quaver')
+    tag = args.tag or github('Quaver/Quaver/releases/latest')['tag_name']
+    match = re.fullmatch(r'v?(\d+(?:\.\d+){1,3}(?:[-+][0-9A-Za-z.-]+)?)', tag)
+    if not match:
+        raise ValueError(f'Unsupported Quaver release tag: {tag}')
+    version = match[1]
+    package_file = Path(evaluate(f'{attr}.meta.position').rsplit(':', 1)[0])
+    deps_file = package_file.with_name('deps.json')
+    originals = {path: path.read_bytes() for path in (package_file, deps_file)}
+    sidecars = [Path(f'{package_file}.cmp')] + [Path(f'{name}.fetchlog') for name in (attr, f'{attr}.monogame', f'{attr}.cimgui')]
+    saved_sidecars = {path: path.read_bytes() if path.exists() else None for path in sidecars}
+    old_version = evaluate(f'{attr}.version')
+    old_tag = evaluate(f'{attr}.src.tag')
+    try:
+        if old_tag != tag or old_version != version:
+            # Upstream uses both bare numeric tags and tags prefixed with v.
+            expression = '"v${finalAttrs.version}"' if tag.startswith('v') else 'finalAttrs.version'
+            text, count = re.subn(
+                r'(?m)^    tag = .*;$',
+                f'    tag = {expression};',
+                package_file.read_text(),
+                count=1,
+            )
+            if count != 1:
+                raise ValueError("Cannot locate Quaver's source tag expression")
+            package_file.write_text(text)
+            # A tag-prefix change can require a new hash without a version change.
+            run(
+                'update-source-version',
+                attr,
+                version,
+                '--ignore-same-version',
+                f'--file={package_file}',
+            )
+        source = Path(output('nix-build', '--no-out-link', '-A', f'{attr}.src'))
+        mono_version, mono_rev = monogame_version(source / 'Wobble/MonoGame.Framework.dll')
+        imgui_version, imgui_rev = cimgui_version(source)
+        changed = update_source(f'{attr}.monogame', mono_version, mono_rev, package_file)
+        changed |= update_source(f'{attr}.cimgui', imgui_version, imgui_rev, package_file)
+        if old_tag == tag and old_version == version and not changed and not args.force:
+            print('Quaver and its source pins are already up to date', file=sys.stderr)
+            print('[]')
+            return
+        with tempfile.TemporaryDirectory(prefix='quaver-update-') as directory:
+            directory = Path(directory)
+            mono_deps = fetch_dependencies(f'{attr}.monogame', directory / 'monogame.json')
+            # The game fetch-deps derivation builds MonoGame first. Make its new
+            # dependencies available without dropping the game's existing ones.
+            write_dependencies(deps_file, json.loads(originals[deps_file]), mono_deps)
+            game_deps = fetch_dependencies(attr, directory / 'quaver.json')
+            write_dependencies(deps_file, mono_deps, game_deps)
+    except BaseException:
+        for path, content in originals.items():
+            path.write_bytes(content)
+        raise
+    finally:
+        for path, content in saved_sidecars.items():
+            if content is None:
+                path.unlink(missing_ok=True)
+            else:
+                path.write_bytes(content)
+    print(json.dumps([{
+        'attrPath': attr,
+        'oldVersion': old_version,
+        'newVersion': version,
+        'files': [str(package_file), str(deps_file)],
+    }]))
+
+if __name__ == '__main__':
+    main()
diff --git a/pkgs/by-name/qu/quaver/writable-path.patch b/pkgs/by-name/qu/quaver/writable-path.patch
new file mode 100644
index 000000000000..13a7bf9912d3
--- /dev/null
+++ b/pkgs/by-name/qu/quaver/writable-path.patch
@@ -0,0 +1,49 @@
+--- a/Wobble/Wobble/Logging/Logger.cs
++++ b/Wobble/Wobble/Logging/Logger.cs
+@@ -23,7 +23,7 @@ static Logger() =>
+         /// <summary>
+         ///     The folder which contains all the logs.
+         /// </summary>
+-        public static string LogsFolder => Path.Join(AppDomain.CurrentDomain.BaseDirectory, "Logs");
++        public static string LogsFolder => Path.Join(WobbleGame.WorkingDirectory, "Logs");
+ 
+         /// <summary>
+         ///     The minimum log level required to log messages.
+--- a/Wobble/Wobble/WobbleGame.cs
++++ b/Wobble/Wobble/WobbleGame.cs
+@@ -34,10 +34,34 @@ public abstract class WobbleGame : Game
+     {
+         static readonly Predicate<SpriteBatch> _beginCalled;
+ 
++        private static string _workingDirectory;
++
+         /// <summary>
+         ///     The current working directory of the executable.
+         /// </summary>
+-        public static string WorkingDirectory => AppDomain.CurrentDomain.BaseDirectory;
++        public static string WorkingDirectory
++        {
++            get
++            {
++                if (!string.IsNullOrEmpty(_workingDirectory))
++                {
++                    return _workingDirectory;
++                }
++                _workingDirectory = AppDomain.CurrentDomain.BaseDirectory;
++                try
++                {
++                    File.WriteAllText(Path.Join(_workingDirectory, ".WritableTest"), "test");
++                    File.Delete(Path.Join(_workingDirectory, ".WritableTest"));
++                }
++                catch (Exception e)
++                when (e is UnauthorizedAccessException || e is IOException)
++                {
++                    _workingDirectory = Path.Join(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData, Environment.SpecialFolderOption.DoNotVerify), "Quaver");
++                    Directory.CreateDirectory(_workingDirectory);
++                }
++                return _workingDirectory;
++            }
++        }
+ 
+         /// <summary>
+         ///     Device period to pass to AudioManager.Initialize().
