From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: 7.83.0 -> 7.84.0
Date: Sat, 10 Jan 2026 10:19:11 +0000
Message-ID: <478686.patch.e65e67f26d0f@nixpkgs.nixlore.dev>
In-Reply-To: <478686@nixpkgs.nixlore.dev>
References: <478686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478686/commits/e65e67f26d0f7278f5c1d4ffffacb396f778f875
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c6c720452bb109f1720276abe3c0b2fd03e43291)
---
 pkgs/by-name/si/signal-desktop/package.nix    |  10 +-
 pkgs/by-name/si/signal-desktop/ringrtc.nix    |   6 +-
 .../signal-desktop/webrtc-fix-gcc-build.patch |  39 ---
 .../si/signal-desktop/webrtc-sources.json     | 224 +++++++++++++-----
 pkgs/by-name/si/signal-desktop/webrtc.nix     |   4 -
 5 files changed, 172 insertions(+), 111 deletions(-)
 delete mode 100644 pkgs/by-name/si/signal-desktop/webrtc-fix-gcc-build.patch

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index ce6c6c948eac..269f59c395de 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -54,13 +54,13 @@ let
     '';
   });
 
-  version = "7.83.0";
+  version = "7.84.0";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "Signal-Desktop";
     tag = "v${version}";
-    hash = "sha256-hzeioXrO9kdFFTGhhY4klrCxRgS1eoGY7+7fTGsN4cY=";
+    hash = "sha256-Ay4mMurnEDNoFkEhxPn4SWBhrkNg94+AGFMrNA0mTcE=";
   };
 
   sticker-creator = stdenv.mkDerivation (finalAttrs: {
@@ -140,15 +140,15 @@ stdenv.mkDerivation (finalAttrs: {
     fetcherVersion = 1;
     hash =
       if withAppleEmojis then
-        "sha256-taF3A2YcqMzqcS401fxRW9wEC/Ol7bVJ6belF4RTIRk="
+        "sha256-/1/sUHt1J6wv/MuaZdE1XbkIkXfrllBoqt8AXP1d0Pw="
       else
-        "sha256-sWxxANPW0W5/tmowoJ7ZPBEBSurKN6C+wZAcLa2QHz8=";
+        "sha256-x2A4sX7m/zNVTEWRXOKD6VsUR+aGjEFhIv+NQVe+RwQ=";
   };
 
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
     SIGNAL_ENV = "production";
-    SOURCE_DATE_EPOCH = 1766066770;
+    SOURCE_DATE_EPOCH = 1767827358;
   };
 
   preBuild = ''
diff --git a/pkgs/by-name/si/signal-desktop/ringrtc.nix b/pkgs/by-name/si/signal-desktop/ringrtc.nix
index eff4bc70f17e..dba9823cff51 100644
--- a/pkgs/by-name/si/signal-desktop/ringrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/ringrtc.nix
@@ -19,16 +19,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ringrtc";
-  version = "2.60.7";
+  version = "2.61.0";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "ringrtc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tTfWAnY7I1Gch/tRr4o7NhoZhZ5+jGoZ1BWgAYl0a+I=";
+    hash = "sha256-84QqCfz+NKVLr2FAEDSFAvCm4RhHhq+174M2rxD/D0s=";
   };
 
-  cargoHash = "sha256-h44LLxKDKBVfBMVdVUtlQdct+sFK553rRoOAXsSYqIM=";
+  cargoHash = "sha256-LpYjNXc/HzV3OYSIyCxDTlL3UZYbOiRkPCBeIqW2hB8=";
 
   preConfigure = ''
     # Check for matching webrtc version
diff --git a/pkgs/by-name/si/signal-desktop/webrtc-fix-gcc-build.patch b/pkgs/by-name/si/signal-desktop/webrtc-fix-gcc-build.patch
deleted file mode 100644
index 701edc9c5d22..000000000000
--- a/pkgs/by-name/si/signal-desktop/webrtc-fix-gcc-build.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-diff --git a/p2p/base/port_interface.h b/p2p/base/port_interface.h
-index f774b3d..c7242d9 100644
---- a/p2p/base/port_interface.h
-+++ b/p2p/base/port_interface.h
-@@ -55,7 +55,7 @@ class PortInterface {
-   virtual ~PortInterface();
- 
-   virtual IceCandidateType Type() const = 0;
--  virtual const Network* Network() const = 0;
-+  virtual const ::webrtc::Network* Network() const = 0;
- 
-   // Methods to set/get ICE role and tiebreaker values.
-   virtual void SetIceRole(IceRole role) = 0;
-diff --git a/pc/codec_vendor.h b/pc/codec_vendor.h
-index 1472225..251afbd 100644
---- a/pc/codec_vendor.h
-+++ b/pc/codec_vendor.h
-@@ -119,7 +119,7 @@ class CodecVendor {
- class CodecLookupHelper {
-  public:
-   virtual ~CodecLookupHelper() = default;
--  virtual PayloadTypeSuggester* PayloadTypeSuggester() = 0;
-+  virtual ::webrtc::PayloadTypeSuggester* PayloadTypeSuggester() = 0;
-   // Look up the codec vendor to use, depending on context.
-   // This call may get additional arguments in the future, to aid
-   // in selection of the correct context.
-diff --git a/pc/jsep_transport.h b/pc/jsep_transport.h
-index ab914f3..3ff6f6f 100644
---- a/pc/jsep_transport.h
-+++ b/pc/jsep_transport.h
-@@ -214,7 +214,7 @@ class JsepTransport {
-     return rtp_dtls_transport_;
-   }
- 
--  scoped_refptr<SctpTransport> SctpTransport() const { return sctp_transport_; }
-+  scoped_refptr<::webrtc::SctpTransport> SctpTransport() const { return sctp_transport_; }
- 
-   // TODO(bugs.webrtc.org/9719): Delete method, update callers to use
-   // SctpTransport() instead.
diff --git a/pkgs/by-name/si/signal-desktop/webrtc-sources.json b/pkgs/by-name/si/signal-desktop/webrtc-sources.json
index 930dfda27d7a..6b824925c682 100644
--- a/pkgs/by-name/si/signal-desktop/webrtc-sources.json
+++ b/pkgs/by-name/si/signal-desktop/webrtc-sources.json
@@ -1,25 +1,25 @@
 {
     "src": {
         "args": {
-            "hash": "sha256-bjbMVnTgSrjHbJOpQz+PSf0kppzX3Wvu5wihPTRY9qg=",
+            "hash": "sha256-M9cwhO7CbaqdffJgFguKkX1WN0q1m/INpb/+B4km15c=",
             "owner": "signalapp",
             "repo": "webrtc",
-            "tag": "7339f"
+            "tag": "7444a"
         },
         "fetcher": "fetchFromGitHub"
     },
     "src/build": {
         "args": {
-            "hash": "sha256-BFKseH/tEQcQ1UF2YPBcfMLY54qBmM7OboC15NFO9e0=",
-            "rev": "66d076c7ab192991f67891b062b35404f3cb0739",
+            "hash": "sha256-UHTiL6tMDu/rhSmfy89QQPwEEdU2kS0IaYBhWKKJ4Yo=",
+            "rev": "045565e91c7360951bddbd0618a20ea59cdd31f3",
             "url": "https://chromium.googlesource.com/chromium/src/build"
         },
         "fetcher": "fetchFromGitiles"
     },
     "src/buildtools": {
         "args": {
-            "hash": "sha256-c1I0yBRDb9JUkywmJJy0IZp802qJRsoQV72ydinzxVs=",
-            "rev": "0c4bbb0f8a874de0a2a15d196031c7303d04fbb3",
+            "hash": "sha256-OOCCh0pSzUPpjlaceYIR2VGQ66eAqUAv8x7kgDfBD/0=",
+            "rev": "3e6e75d1961a90054ee0e3030ee66b6a04164c10",
             "url": "https://chromium.googlesource.com/chromium/src/buildtools"
         },
         "fetcher": "fetchFromGitiles"
@@ -35,40 +35,40 @@
     },
     "src/testing": {
         "args": {
-            "hash": "sha256-PkTTET3CB1pQLipi0e6m+fVhf7S3MSEqiYeLFg9Pbjs=",
-            "rev": "305de9533d3ee2840af0b3f2c8ed0b32802b0a5d",
+            "hash": "sha256-UT4DGNjd+F6liecGeXDwS5Zast4ZriOinbrXAqd96ks=",
+            "rev": "c030c132cbab406942fb208b7180f8846aa4abf1",
             "url": "https://chromium.googlesource.com/chromium/src/testing"
         },
         "fetcher": "fetchFromGitiles"
     },
     "src/third_party": {
         "args": {
-            "hash": "sha256-P0fhs0vabiD7+C2ILX6gE62RKXfXbLmHRjbWLpqY48g=",
-            "rev": "e30091e8987ee0bb0cd30bc467250a96a7614762",
+            "hash": "sha256-qxIivQe2O9L6N5T5RpjtdSXvEFQ4CDZtMSounS8iixw=",
+            "rev": "de738129ebb915bbe34cdf06520c7050ef8aa9d9",
             "url": "https://chromium.googlesource.com/chromium/src/third_party"
         },
         "fetcher": "fetchFromGitiles"
     },
     "src/third_party/boringssl/src": {
         "args": {
-            "hash": "sha256-bpsZTEQ2/TE7xxhOtDz5PKzkOClImHtCTgOaINzg8Vk=",
-            "rev": "ddb2ca4b48fca9a1c468d83dc513b837331843ac",
+            "hash": "sha256-yGBxpmWrFURe3gziO3en5ZKs9wAup8XEwHhzq+cKVu8=",
+            "rev": "db638238d29708a20b991af3b2488e45a8bbcf71",
             "url": "https://boringssl.googlesource.com/boringssl.git"
         },
         "fetcher": "fetchFromGitiles"
     },
     "src/third_party/breakpad/breakpad": {
         "args": {
-            "hash": "sha256-8OfbSe+ly/5FFYk8NubAV39ACMr5S4wbLBVdiQHWeok=",
-            "rev": "ff252ff6faf5e3a52dc4955aab0d84831697dc94",
+            "hash": "sha256-jGdQyM3+p3qt+Hjt44Wpg7XKiUt7kz9Lv1xRG7vp+dM=",
+            "rev": "a1220f673dc44632e821bd1a217089e5a159a203",
             "url": "https://chromium.googlesource.com/breakpad/breakpad.git"
         },
         "fetcher": "fetchFromGitiles"
     },
     "src/third_party/catapult": {
         "args": {
-            "hash": "sha256-khxdFV6fxbTazz195MlxktLlihXytpNYCykLrI8nftM=",
-            "rev": "0fd1415f0cf3219ba097d37336141897fab7c5e9",
+            "hash": "sha256-Is8yDmTyNyseTBPIDwIlhRthqfkFPgQIvu3b6u5c0m0=",
+            "rev": "04c85a1d0e324464c6be4b3d193b47cb6177d03a",
             "url": "https://chromium.googlesource.com/catapult.git"
         },
         "fetcher": "fetchFromGitiles"
@@ -99,12 +99,20 @@
     },
     "src/third_party/compiler-rt/src": {
         "args": {
-            "hash": "sha256-TANkUmIqP+MirWFmegENuJEFK+Ve/o0A0azuxTzeAo8=",
-            "rev": "dc425afb37a69b60c8c02fef815af29e91b61773",
+            "hash": "sha256-MHamj1BEwae6pohqjrMULEp2hrh8+jGDxNgYbzqtGK0=",
+            "rev": "dbef1a89100395f128231024d0c07e4dcfe72140",
             "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/compiler-rt.git"
         },
         "fetcher": "fetchFromGitiles"
     },
+    "src/third_party/cpuinfo/src": {
+        "args": {
+            "hash": "sha256-JW83AgI1cWv4TSpXNe9sv/hNYAA7MOdUeTHY8+0lHgc=",
+            "rev": "877328f188a3c7d1fa855871a278eb48d530c4c0",
+            "url": "https://chromium.googlesource.com/external/github.com/pytorch/cpuinfo.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
     "src/third_party/crc32c/src": {
         "args": {
             "hash": "sha256-KBraGaO5LmmPP+p8RuDogGldbTWdNDK+WzF4Q09keuE=",
@@ -115,60 +123,100 @@
     },
     "src/third_party/dav1d/libdav1d": {
         "args": {
-            "hash": "sha256-2J4M6EkfVtPLUpRWwzXdLkvJio4gskC0ihZnM5H3qYc=",
-            "rev": "716164239ad6e6b11c5dcdaa3fb540309d499833",
+            "hash": "sha256-dPVDZ4SyrHWsRWERUl6UKbbdUG/5dC/UTte6sItMYxg=",
+            "rev": "af5cf2b1e7f03d6f6de84477e1ca8eed1f3eb03d",
             "url": "https://chromium.googlesource.com/external/github.com/videolan/dav1d.git"
         },
         "fetcher": "fetchFromGitiles"
     },
     "src/third_party/depot_tools": {
         "args": {
-            "hash": "sha256-+jbfCtruv6MR+A/uzw5WaSj2u92W6bB/vmLBCzL39mM=",
-            "rev": "d85491b0a1dcb82dd8e124a876ecd7e3d50dc5e8",
+            "hash": "sha256-oL/WjK90HWqtyE0sJhDUp3UxlC8jr4dZfp+Q80xu3sM=",
+            "rev": "675a3a9ccd7cf9367bb4caa58c30f08b56d45ef5",
             "url": "https://chromium.googlesource.com/chromium/tools/depot_tools.git"
         },
         "fetcher": "fetchFromGitiles"
     },
+    "src/third_party/eigen3/src": {
+        "args": {
+            "hash": "sha256-ZXDzAuvTu46YhieLIQ7MSQ0os+v2RF+KBtFuKU9fCWE=",
+            "rev": "430e35fbd15d3c946d2d2ba19ec41c16ba217cb3",
+            "url": "https://chromium.googlesource.com/external/gitlab.com/libeigen/eigen.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/farmhash/src": {
+        "args": {
+            "hash": "sha256-5n58VEUxa/K//jAfZqG4cXyfxrp50ogWDNYcgiXVHdc=",
+            "rev": "816a4ae622e964763ca0862d9dbd19324a1eaf45",
+            "url": "https://chromium.googlesource.com/external/github.com/google/farmhash.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
     "src/third_party/ffmpeg": {
         "args": {
-            "hash": "sha256-c5w8CuyE1J0g79lrNq1stdqc1JaAkMbtscdcywmAEMY=",
-            "rev": "d2d06b12c22d27af58114e779270521074ff1f85",
+            "hash": "sha256-ZeFzrCE9LkDcp3VTMJkm5ypX29RGZCyZkp3tEr7yFKU=",
+            "rev": "9e751092c9498b84bbb77e2e0689ef9f50fe608f",
             "url": "https://chromium.googlesource.com/chromium/third_party/ffmpeg.git"
         },
         "fetcher": "fetchFromGitiles"
     },
     "src/third_party/flatbuffers/src": {
         "args": {
-            "hash": "sha256-tbc45o0MbMvK5XqRUJt5Eg8BU6+TJqlmwFgQhHq6wRM=",
-            "rev": "8db59321d9f02cdffa30126654059c7d02f70c32",
+            "hash": "sha256-u5AVjbep3iWwGNXLrkPJUnF8SbmIXlHOYoy3NIlUl/E=",
+            "rev": "1c514626e83c20fffa8557e75641848e1e15cd5e",
             "url": "https://chromium.googlesource.com/external/github.com/google/flatbuffers.git"
         },
         "fetcher": "fetchFromGitiles"
     },
     "src/third_party/fontconfig/src": {
         "args": {
-            "hash": "sha256-6HLV0U/MA1XprKJ70TKvwUBdkGQPwgqP4Oj5dINsKp0=",
-            "rev": "86b48ec01ece451d5270d0c5181a43151e45a042",
+            "hash": "sha256-2h0dWn7MxAX+4o2tMZLyjRFAES+FTMaGaf8M7ySkSV8=",
+            "rev": "f0ed9c3f43161d3555f6f7a5234b22fe7ca60727",
             "url": "https://chromium.googlesource.com/external/fontconfig.git"
         },
         "fetcher": "fetchFromGitiles"
     },
+    "src/third_party/fp16/src": {
+        "args": {
+            "hash": "sha256-CR7h1d9RFE86l6btk4N8vbQxy0KQDxSMvckbiO87JEg=",
+            "rev": "3d2de1816307bac63c16a297e8c4dc501b4076df",
+            "url": "https://chromium.googlesource.com/external/github.com/Maratyszcza/FP16.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
     "src/third_party/freetype/src": {
         "args": {
-            "hash": "sha256-oiezGGrPlHVGi24IpLr6UfUs7gT+Epzw37TtAkEixek=",
-            "rev": "08805be530d6820d2bf8a1b7685826de40f06812",
+            "hash": "sha256-b74O5i4xhHq8y0qepP8Wup2nuj9LFzBX7ahMCCVhc98=",
+            "rev": "d3668e00da732654b50e4e81f982544ed6e26390",
             "url": "https://chromium.googlesource.com/chromium/src/third_party/freetype2.git"
         },
         "fetcher": "fetchFromGitiles"
     },
     "src/third_party/fuzztest/src": {
         "args": {
-            "hash": "sha256-uWPhInzuidI4smFRjRF95aaVNTsehKd/1y4uRzr12mk=",
-            "rev": "7bab06ff5fbbf8b8cce05a8661369dc2e11cde66",
+            "hash": "sha256-gMIDf/Alh9BCk0Gm0m+mmhHoKreHCiN7/WOomcMbS/k=",
+            "rev": "e101ca021a40733d0fa76a3bd9b49b5f76da4f8a",
             "url": "https://chromium.googlesource.com/external/github.com/google/fuzztest.git"
         },
         "fetcher": "fetchFromGitiles"
     },
+    "src/third_party/fxdiv/src": {
+        "args": {
+            "hash": "sha256-LjX5kivfHbqCIA5pF9qUvswG1gjOFo3CMpX0VR+Cn38=",
+            "rev": "63058eff77e11aa15bf531df5dd34395ec3017c8",
+            "url": "https://chromium.googlesource.com/external/github.com/Maratyszcza/FXdiv.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/gemmlowp/src": {
+        "args": {
+            "hash": "sha256-e6AeRhZioIiTG5R+IA9g2GBqI4o74wijJYmqINLOtQs=",
+            "rev": "16e8662c34917be0065110bfcd9cc27d30f52fdf",
+            "url": "https://chromium.googlesource.com/external/github.com/google/gemmlowp.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
     "src/third_party/google_benchmark/src": {
         "args": {
             "hash": "sha256-cH8s1gP6kCcojAAfTt5iQCVqiAaSooNk4BdaILujM3w=",
@@ -179,16 +227,16 @@
     },
     "src/third_party/googletest/src": {
         "args": {
-            "hash": "sha256-07pEo2gj3n/IOipqz7UpZkBOywZt7FkfZFCnVyp3xYw=",
-            "rev": "373af2e3df71599b87a40ce0e37164523849166b",
+            "hash": "sha256-A3kDQbt9ITaxCjl/tJtwySsPUyH+NNb8erdjBzq81o8=",
+            "rev": "244cec869d12e53378fa0efb610cd4c32a454ec8",
             "url": "https://chromium.googlesource.com/external/github.com/google/googletest.git"
         },
         "fetcher": "fetchFromGitiles"
     },
     "src/third_party/grpc/src": {
         "args": {
-            "hash": "sha256-5vv8V/hEKalfHa2Qo8QIxLvXoamcLxNQ/bcqY8vCvjk=",
-            "rev": "806e186735cc3bf4375f43d2d6a9483c607e4278",
+            "hash": "sha256-JUws1tD5/4mfx/muCkx5FvQoh0Vb2mD5/bIacCAZVAg=",
+            "rev": "de6ce7f32b1bf254d2b4c04e8872b63284632fd3",
             "url": "https://chromium.googlesource.com/external/github.com/grpc/grpc.git"
         },
         "fetcher": "fetchFromGitiles"
@@ -203,8 +251,8 @@
     },
     "src/third_party/harfbuzz-ng/src": {
         "args": {
-            "hash": "sha256-lNnCtgIegUy4DLhYaGZXcEaFw83KWAHoKpz69AEsWp4=",
-            "rev": "9f83bbbe64654b45ba5bb06927ff36c2e7588495",
+            "hash": "sha256-gUUXBd2/di6MYhUzo0QkGQvRY6KLcy7qdDlSClnmnL8=",
+            "rev": "7d936359a27abb2d7cb14ecc102463bb15c11843",
             "url": "https://chromium.googlesource.com/external/github.com/harfbuzz/harfbuzz.git"
         },
         "fetcher": "fetchFromGitiles"
@@ -243,28 +291,36 @@
     },
     "src/third_party/libaom/source/libaom": {
         "args": {
-            "hash": "sha256-cER77Q9cM5rh+oeh1LDyKDZyQK5VbtE/ANNTN2cYzMo=",
-            "rev": "e91b7aa26d6d0979bba2bee5e1c27a7a695e0226",
+            "hash": "sha256-s+fFufuRRGfItmd63IbHCR6ScANkJ49y+fsIGhTdwZE=",
+            "rev": "dcfc0bd1934130570d04597a3b75de0824dc434d",
             "url": "https://aomedia.googlesource.com/aom.git"
         },
         "fetcher": "fetchFromGitiles"
     },
     "src/third_party/libc++/src": {
         "args": {
-            "hash": "sha256-34+xTZqWpm+1aks2b4nPD3WRJTkTxNj6ZjTuMveiQ+M=",
-            "rev": "adbb4a5210ae2a8a4e27fa6199221156c02a9b1a",
+            "hash": "sha256-IemCFOw1X+Kcna6cuj9e29FUhitqvVGn1DeMCShkbOs=",
+            "rev": "b77132b512d5411f8393fd3decb3abaeaf1d3ec8",
             "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxx.git"
         },
         "fetcher": "fetchFromGitiles"
     },
     "src/third_party/libc++abi/src": {
         "args": {
-            "hash": "sha256-wO64dyP1O3mCBh/iiRkSzaWMkiDkb7B98Avd4SpnY70=",
-            "rev": "a6c815c69d55ec59d020abde636754d120b402ad",
+            "hash": "sha256-7TUY05CW5OCyd1C1oq69rptr1RkvOMS+1CAJc7yKRFQ=",
+            "rev": "864f61dc9253d56586ada34c388278565ef513f6",
             "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxxabi.git"
         },
         "fetcher": "fetchFromGitiles"
     },
+    "src/third_party/libgav1/src": {
+        "args": {
+            "hash": "sha256-BgTfWmbcMvJB1KewJpRcMtbOd2FVuJ+fi1zAXBXfkrg=",
+            "rev": "c05bf9be660cf170d7c26bd06bb42b3322180e58",
+            "url": "https://chromium.googlesource.com/codecs/libgav1.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
     "src/third_party/libjpeg_turbo": {
         "args": {
             "hash": "sha256-Ig+tmprZDvlf/M72/DTar2pbxat9ZElgSqdXdoM0lPs=",
@@ -273,6 +329,14 @@
         },
         "fetcher": "fetchFromGitiles"
     },
+    "src/third_party/libpfm4/src": {
+        "args": {
+            "hash": "sha256-awpZ22rovLZWQkX/qog93vL4u2gJ+F3w5IGFNlZ0heQ=",
+            "rev": "964baf9d35d5f88d8422f96d8a82c672042e7064",
+            "url": "https://chromium.googlesource.com/external/git.code.sf.net/p/perfmon2/libpfm4.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
     "src/third_party/libsrtp": {
         "args": {
             "hash": "sha256-bkG1+ss+1a2rCHGwZjhvf5UaNVbPPZJt9HZSIPBKGwM=",
@@ -283,32 +347,32 @@
     },
     "src/third_party/libunwind/src": {
         "args": {
-            "hash": "sha256-GmLreEtoyHMXr6mZgZ7NS1ZaS9leB9eMbISeN7qmfqw=",
-            "rev": "84c5262b57147e9934c0a8f2302d989b44ec7093",
+            "hash": "sha256-veSxr/ICnBsdP+3vWjCbPxduHiEzbT0DUdwfo0xcM30=",
+            "rev": "322be580a5a193a921c349a15747eeeb9a716ad1",
             "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libunwind.git"
         },
         "fetcher": "fetchFromGitiles"
     },
     "src/third_party/libvpx/source/libvpx": {
         "args": {
-            "hash": "sha256-BbXiBbnGwdsbZCZIpurfTzYvDUCysdt+ocRh6xvuUI8=",
-            "rev": "a985e5e847a2fe69bef3e547cf25088132194e39",
+            "hash": "sha256-44k28SJ7AbcABv1YV1tICtJ1II4AXTuvcAELSTUht6c=",
+            "rev": "8d00aca60b951444582b1373e4e47f0ca6e0871c",
             "url": "https://chromium.googlesource.com/webm/libvpx.git"
         },
         "fetcher": "fetchFromGitiles"
     },
     "src/third_party/libyuv": {
         "args": {
-            "hash": "sha256-ievGlutmOuuEEhWS82vMqxwqXCq8PF3508N0MCMPQus=",
-            "rev": "cdd3bae84818e78466fec1ce954eead8f403d10c",
+            "hash": "sha256-9Qn1v9iUrk28bjW9HGepvzEM0wrpmCiA43+a/GPc9/s=",
+            "rev": "5b22f31cb5d39c1309a589f148678c2a217e75db",
             "url": "https://chromium.googlesource.com/libyuv/libyuv.git"
         },
         "fetcher": "fetchFromGitiles"
     },
     "src/third_party/llvm-libc/src": {
         "args": {
-            "hash": "sha256-MgOyCveySgpUoIj6jJGbDjzMVpPDbeKtvpFUC+ocdsY=",
-            "rev": "8ec6b26421b5fa7aa876fdab486fa1decc558326",
+            "hash": "sha256-U/ToyQwIzZlaPic6LAnR17ySrZ6eGhReJ6iKVFrIHPg=",
+            "rev": "0c61a55402c6a0d9d6ca2aeb3c6a2613a8bc8c55",
             "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libc.git"
         },
         "fetcher": "fetchFromGitiles"
@@ -329,6 +393,14 @@
         },
         "fetcher": "fetchFromGitiles"
     },
+    "src/third_party/neon_2_sse/src": {
+        "args": {
+            "hash": "sha256-AkDAHOPO5NdXXk0hETS5D67mzw0RVXwPDDKqM0XXo5g=",
+            "rev": "eb8b80b28f956275e291ea04a7beb5ed8289e872",
+            "url": "https://chromium.googlesource.com/external/github.com/intel/ARM_NEON_2_x86_SSE.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
     "src/third_party/openh264/src": {
         "args": {
             "hash": "sha256-tf0lnxATCkoq+xRti6gK6J47HwioAYWnpEsLGSA5Xdg=",
@@ -339,32 +411,64 @@
     },
     "src/third_party/perfetto": {
         "args": {
-            "hash": "sha256-JwoqF2VWrkwcokaGY6bo73YJWtO7lDnvOqFCBmIEBXY=",
-            "rev": "0c893ed6bf6b42e3fee58daf3380d301c72550ed",
+            "hash": "sha256-FfOCX3Z7aKGkMAf8hK5itt7+8N5kBRd9NJGjOLiUjQs=",
+            "rev": "d5bbee7afdf259af4212929ccbff467dd5349953",
             "url": "https://chromium.googlesource.com/external/github.com/google/perfetto.git"
         },
         "fetcher": "fetchFromGitiles"
     },
     "src/third_party/protobuf-javascript/src": {
         "args": {
-            "hash": "sha256-c/aC+LZQtedL5oouUXw2eTF6xD7LN3J3C0q3D0wl+W0=",
-            "rev": "28bf5df73ef2f345a936d9cc95d64ba8ed426a53",
+            "hash": "sha256-1o6N9+1wsQSu1B4w5LlGlwzIUmuPCIYHPqwOyt234ZM=",
+            "rev": "e6d763860001ba1a76a63adcff5efb12b1c96024",
             "url": "https://chromium.googlesource.com/external/github.com/protocolbuffers/protobuf-javascript"
         },
         "fetcher": "fetchFromGitiles"
     },
+    "src/third_party/pthreadpool/src": {
+        "args": {
+            "hash": "sha256-M9uMq/ZkvrWNep+CIFzx6xLfepLkfY8tjgL7ed2vjU0=",
+            "rev": "f5a07eddbf4be8f23e29e60a2ccf66b78b71f119",
+            "url": "https://chromium.googlesource.com/external/github.com/google/pthreadpool.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
     "src/third_party/re2/src": {
         "args": {
-            "hash": "sha256-vjh4HI4JKCMAf5SZeqstb0M01w8ssaTwwrLAUsrFkkQ=",
-            "rev": "8451125897dd7816a5c118925e8e42309d598ecc",
+            "hash": "sha256-e18aSNVEE42LNzCDMay/Fa3BNg36pBPeEtfNvWqlnWE=",
+            "rev": "6569a9a3df256f4c0c3813cb8ee2f8eef6e2c1fb",
             "url": "https://chromium.googlesource.com/external/github.com/google/re2.git"
         },
         "fetcher": "fetchFromGitiles"
     },
+    "src/third_party/ruy/src": {
+        "args": {
+            "hash": "sha256-fV0El2ZgjxLqstKVN35SL72+diHNK0FkBmG5UwVZFrk=",
+            "rev": "9940fbf1e0c0863907e77e0600b99bb3e2bc2b9f",
+            "url": "https://chromium.googlesource.com/external/github.com/google/ruy.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/tflite/src": {
+        "args": {
+            "hash": "sha256-9RWrxIDA2vvobr9Cg13SkwfScw+Lk/NCeaPVIXTCKmY=",
+            "rev": "313f58ae85278ced9ccc7f90ee630bdf8735c52f",
+            "url": "https://chromium.googlesource.com/external/github.com/tensorflow/tensorflow.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/xnnpack/src": {
+        "args": {
+            "hash": "sha256-oxpMzIFwJ3L5cYLkwcSL7a8XS1AGHXKQjwtHoe/2mZw=",
+            "rev": "4d098efeac50c44a7c03e6feb1794908db4c3158",
+            "url": "https://chromium.googlesource.com/external/github.com/google/XNNPACK.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
     "src/tools": {
         "args": {
-            "hash": "sha256-9CYGP9LI/fSHUAjqvXxyNZZVwxkr5TdEZME4l/7fizM=",
-            "rev": "ec8f1c6113753a31c55b6d6bddfbe198046029a8",
+            "hash": "sha256-a3sRfYOVGgroZu25lPS+jGN5Nf/lhfKvKhMl8WiAybs=",
+            "rev": "3b73a00861c1cc1d6308e20786f42045b77864cd",
             "url": "https://chromium.googlesource.com/chromium/src/tools"
         },
         "fetcher": "fetchFromGitiles"
diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
index b0f3968145b0..b4c02a195b94 100644
--- a/pkgs/by-name/si/signal-desktop/webrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/webrtc.nix
@@ -57,10 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     pulseaudio
   ];
 
-  patches = [
-    ./webrtc-fix-gcc-build.patch
-  ];
-
   postPatch = ''
     substituteInPlace build/toolchain/linux/BUILD.gn \
       --replace-fail 'toolprefix = "aarch64-linux-gnu-"' 'toolprefix = ""'
