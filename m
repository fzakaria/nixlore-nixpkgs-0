From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] google-cloud-sdk: 529.0.0 -> 537.0.0
Date: Thu, 04 Sep 2025 08:10:44 +0000
Message-ID: <440085.patch.26fc91e1d122@nixpkgs.nixlore.dev>
In-Reply-To: <440085@nixpkgs.nixlore.dev>
References: <440085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440085/commits/26fc91e1d122798bceeee1277f6b7055dce5d907
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go/google-cloud-sdk/components.json       | 944 +++++++-----------
 pkgs/by-name/go/google-cloud-sdk/data.nix     |  22 +-
 2 files changed, 363 insertions(+), 603 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/components.json b/pkgs/by-name/go/google-cloud-sdk/components.json
index 8d03b5379134..3541c5d72d88 100644
--- a/pkgs/by-name/go/google-cloud-sdk/components.json
+++ b/pkgs/by-name/go/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "5a65179c291bc480696ca323d2f8c4874985458303eff8f233e16cdca4e88e6f",
         "contents_checksum": "038c999c7a7d70d5133eab7dc5868c4c3d0358431dad250f9833306af63016c8",
         "size": 800,
-        "source": "components/google-cloud-sdk-alpha-20250627154417.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -23,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "2025.06.27"
+        "build_number": 20250829143545,
+        "version_string": "2025.08.29"
       }
     },
     {
@@ -1050,10 +1050,10 @@
     },
     {
       "data": {
-        "checksum": "1f748fc17503f86d02c7189788ade13401d76cb0cf686f1dacf5c710a689a603",
-        "contents_checksum": "d362f20630443f9d715affa7dbf11010810e2361aa3d70444fdaa64529a4b258",
-        "size": 143373114,
-        "source": "components/google-cloud-sdk-app-engine-java-20250509144819.tar.gz",
+        "checksum": "46e54abbdd57d1571acd3101fac6040d897a2fffdd682e234db224acb014b6eb",
+        "contents_checksum": "08b1be7a13bbcb5284175730e0fe34a0eca687099eeb3d51d0eaf595b63fb363",
+        "size": 143701645,
+        "source": "components/google-cloud-sdk-app-engine-java-20250711193911.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1072,16 +1072,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250509144819,
-        "version_string": "2.0.36"
+        "build_number": 20250711193911,
+        "version_string": "2.0.38"
       }
     },
     {
       "data": {
-        "checksum": "c8cf504f5e5d32fae1c9abdc7ffc676fc006e4707b45d945596299048917ba39",
-        "contents_checksum": "17e4f11e6672ec79535a2d495a4c1046e0efa62034cd63917e54fe737b2aa215",
-        "size": 4013324,
-        "source": "components/google-cloud-sdk-app-engine-python-20250627154417.tar.gz",
+        "checksum": "6d8724a89d15be30bc40fff4cee57dc2869de3ee4fa4624c2e7319937a20c42d",
+        "contents_checksum": "2a024a7d11c4cf9989f153928ff0977e82c46d002f09453cc6393c924d32e729",
+        "size": 4013786,
+        "source": "components/google-cloud-sdk-app-engine-python-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1101,8 +1101,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "1.9.117"
+        "build_number": 20250822133333,
+        "version_string": "1.9.118"
       }
     },
     {
@@ -1133,251 +1133,12 @@
         "version_string": "1.9.109"
       }
     },
-    {
-      "dependencies": [
-        "appctl-darwin-x86",
-        "appctl-darwin-x86_64",
-        "appctl-linux-x86",
-        "appctl-linux-x86_64",
-        "appctl-windows-x86",
-        "appctl-windows-x86_64"
-      ],
-      "details": {
-        "description": "Provides appctl executable.",
-        "display_name": "Appctl"
-      },
-      "gdu_only": false,
-      "id": "appctl",
-      "is_configuration": false,
-      "is_hidden": false,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86",
-          "x86_64"
-        ],
-        "operating_systems": [
-          "LINUX",
-          "MACOSX",
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 0,
-        "version_string": "0.1.12"
-      }
-    },
-    {
-      "data": {
-        "checksum": "dc1346aa497ab9856a61d4baadb999d46a025616b0fb941499930e8cd2bb08ef",
-        "contents_checksum": "dc9f7c06e11b6368358bc374d1a281896df26bc2b5d8403e27645452d551db54",
-        "size": 19669923,
-        "source": "components/google-cloud-sdk-appctl-darwin-x86-20200626165905.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "appctl"
-      ],
-      "details": {
-        "description": "Provides appctl executable.",
-        "display_name": "Appctl (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "appctl-darwin-x86",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86"
-        ],
-        "operating_systems": [
-          "MACOSX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20200626165905,
-        "version_string": "0.1.12"
-      }
-    },
-    {
-      "data": {
-        "checksum": "73702c9e36f3fa25d3cba2f5b747ccaf40d4439a4beca2187c775cf0b87b5ba0",
-        "contents_checksum": "8f6243a30cde23bea18034fe4b1dcd8373a2e410d92fc784d5708ffb817bb418",
-        "size": 19381598,
-        "source": "components/google-cloud-sdk-appctl-darwin-x86_64-20200626165905.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "appctl"
-      ],
-      "details": {
-        "description": "Provides appctl executable.",
-        "display_name": "Appctl (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "appctl-darwin-x86_64",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86_64"
-        ],
-        "operating_systems": [
-          "MACOSX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20200626165905,
-        "version_string": "0.1.12"
-      }
-    },
-    {
-      "data": {
-        "checksum": "f9e00574acdc98da65aa7167a11bb1d349e8811f4aabc7a9cad231959a578017",
-        "contents_checksum": "bec7f3d72271d31f4be1516919207d8ab9a5364546339aa6361d47a06e764d44",
-        "size": 20215575,
-        "source": "components/google-cloud-sdk-appctl-linux-x86-20200626165905.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "appctl"
-      ],
-      "details": {
-        "description": "Provides appctl executable.",
-        "display_name": "Appctl (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "appctl-linux-x86",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86"
-        ],
-        "operating_systems": [
-          "LINUX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20200626165905,
-        "version_string": "0.1.12"
-      }
-    },
-    {
-      "data": {
-        "checksum": "1017488e55a6316d6fb51ebfa8306cc58b2f6f24186686f6258c46b2b39d6781",
-        "contents_checksum": "9db848fc1e8721f80b5937dea801d18912d22aeed5682671e77f6d29959be483",
-        "size": 22041660,
-        "source": "components/google-cloud-sdk-appctl-linux-x86_64-20200626165905.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "appctl"
-      ],
-      "details": {
-        "description": "Provides appctl executable.",
-        "display_name": "Appctl (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "appctl-linux-x86_64",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86_64"
-        ],
-        "operating_systems": [
-          "LINUX"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20200626165905,
-        "version_string": "0.1.12"
-      }
-    },
-    {
-      "data": {
-        "checksum": "1d4bffafcbc0f1a378048123fd838cfaebab55c73c286e7b5128328750268262",
-        "contents_checksum": "908ec0c86e7f779641888f42b7f3b39f98fb91de8c68f4a24d360b1d3050d646",
-        "size": 19638844,
-        "source": "components/google-cloud-sdk-appctl-windows-x86-20200626165905.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "appctl"
-      ],
-      "details": {
-        "description": "Provides appctl executable.",
-        "display_name": "Appctl (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "appctl-windows-x86",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86"
-        ],
-        "operating_systems": [
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20200626165905,
-        "version_string": "0.1.12"
-      }
-    },
-    {
-      "data": {
-        "checksum": "3ecd725f24eef4715946387442e06af0f9ced436f37d1c9428480fdaa2df034b",
-        "contents_checksum": "0cfec25922905ba72982b630f026045233a0f567220262b3b0aec169559b0732",
-        "size": 19657321,
-        "source": "components/google-cloud-sdk-appctl-windows-x86_64-20200626165905.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "appctl"
-      ],
-      "details": {
-        "description": "Provides appctl executable.",
-        "display_name": "Appctl (Platform Specific)"
-      },
-      "gdu_only": false,
-      "id": "appctl-windows-x86_64",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "architectures": [
-          "x86_64"
-        ],
-        "operating_systems": [
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20200626165905,
-        "version_string": "0.1.12"
-      }
-    },
     {
       "data": {
         "checksum": "707d412854a14450b4fddee199d258e75946fe51b44eb2980c8cd7e274c15760",
         "contents_checksum": "0b4e9d8e6394dc841aece07ca4da91920a460cbd7ec22495be4a2b4f46635b4d",
         "size": 797,
-        "source": "components/google-cloud-sdk-beta-20250627154417.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1395,8 +1156,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "2025.06.27"
+        "build_number": 20250829143545,
+        "version_string": "2025.08.29"
       }
     },
     {
@@ -1720,10 +1481,10 @@
     },
     {
       "data": {
-        "checksum": "bc96e248a1bbf47c04caa0f89d32eea0a98e4bf0c6dd632ea291eca20e47c331",
-        "contents_checksum": "62fc47992a746c10601481be90ec50e2d92272b818f8f4eea4c3a5a0725e9001",
-        "size": 1850167,
-        "source": "components/google-cloud-sdk-bq-20250627154417.tar.gz",
+        "checksum": "ddb27167afd5c4ed44db8492b6778ab982fb961089f816ca061c7b398aba1a46",
+        "contents_checksum": "37acbc41ff49a6f6cdd589b038c16cee5d02eb349af440c30284dd7f5533e920",
+        "size": 1856368,
+        "source": "components/google-cloud-sdk-bq-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1743,8 +1504,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "2.1.19"
+        "build_number": 20250829143545,
+        "version_string": "2.1.22"
       }
     },
     {
@@ -1841,7 +1602,7 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.12.8"
+        "version_string": "3.12.10"
       }
     },
     {
@@ -1909,10 +1670,10 @@
     },
     {
       "data": {
-        "checksum": "f9414aaf484198954e022b0c430347e7f835d838d392c65130b867dcc4ae3940",
-        "contents_checksum": "418cb3917fef9f9aa955b06a1a4d6d9a1a22467d88ea1ce96dfcd7f5618b5194",
-        "size": 19825770,
-        "source": "components/google-cloud-sdk-bundled-python3-windows-x86-20250131143518.tar.gz",
+        "checksum": "8847c7c93d5ebadc114622563abff1b4d1b5e836d394836f31185ee1f4338531",
+        "contents_checksum": "4d7197b9f354cf257448c0cb3dce00e532d693d424018152f7e5f71e89cfdefa",
+        "size": 19948672,
+        "source": "components/google-cloud-sdk-bundled-python3-windows-x86-20250718154810.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1938,16 +1699,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250131143518,
-        "version_string": "3.12.8"
+        "build_number": 20250718154810,
+        "version_string": "3.12.10"
       }
     },
     {
       "data": {
-        "checksum": "bef3a4bc8056118fcaabfa264f0e313cfd03eb7e1ba09bc8aa6ee260abb68789",
-        "contents_checksum": "9976bb26b6ffa4fe24ddafbd7e7546fe7841943e7a1a233d9f06100e9ea3924e",
-        "size": 22161271,
-        "source": "components/google-cloud-sdk-bundled-python3-windows-x86_64-20250131143518.tar.gz",
+        "checksum": "773dbb1945a6686521f4852b0cef8958bc02e7f8847fb278a571a0a7e3128c2c",
+        "contents_checksum": "c7a19db17deecec147b5acdf3ba418c8f2fe3840d4674e57a4b2a246a3d5a2f3",
+        "size": 22268162,
+        "source": "components/google-cloud-sdk-bundled-python3-windows-x86_64-20250718154810.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1973,8 +1734,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250131143518,
-        "version_string": "3.12.8"
+        "build_number": 20250718154810,
+        "version_string": "3.12.10"
       }
     },
     {
@@ -2012,15 +1773,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.23.2"
+        "version_string": "1.24.1"
       }
     },
     {
       "data": {
-        "checksum": "79e6e0c27d53a586ec4b65f3b94afce56cc5b1587c712369a4b63f032c29c088",
-        "contents_checksum": "f4aae02339fe3b213ca5d0ca06da149f8ea12aefb0ce0f322a07f301fbf883f0",
-        "size": 20238986,
-        "source": "components/google-cloud-sdk-cbt-darwin-arm-20250425151051.tar.gz",
+        "checksum": "0c7349ecfb4af10111f10884287e5ca1494cca27890256b4e6b3f5c8145b963f",
+        "contents_checksum": "f24d12b67bdbbe7429f0927c97f5e5f696596bdb42dff232e532d25b4ab92154",
+        "size": 20763326,
+        "source": "components/google-cloud-sdk-cbt-darwin-arm-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2045,8 +1806,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250425151051,
-        "version_string": "1.23.2"
+        "build_number": 20250822133333,
+        "version_string": "1.24.1"
       }
     },
     {
@@ -2085,10 +1846,10 @@
     },
     {
       "data": {
-        "checksum": "b73c80112bb0bc302f3a760d5a7df73290cb387185827e587b63fab409e0e218",
-        "contents_checksum": "67e6c5c14d7245616d428d644580cd4b494ec2ba4c25d845e173e43ff87c40ff",
-        "size": 21171932,
-        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20250425151051.tar.gz",
+        "checksum": "d8d54e19ba7d9508f5cffcd1b8292ba348a3adf4853b5bf0772ee1b8fca9336e",
+        "contents_checksum": "2084ee1ad42846c48972016e1389659d9ca6f3e3774da5caf5e076b1fef339c1",
+        "size": 21722019,
+        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2113,16 +1874,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250425151051,
-        "version_string": "1.23.2"
+        "build_number": 20250822133333,
+        "version_string": "1.24.1"
       }
     },
     {
       "data": {
-        "checksum": "debf8cf3f1616f3fd81acf0ef7ada142cc16ae9a521ec5a44069db6a3797d48c",
-        "contents_checksum": "a300c56941402f956a5abd8bfbfaa35be73baf0bb52d32cbf9f904983efa0b64",
-        "size": 19610690,
-        "source": "components/google-cloud-sdk-cbt-linux-arm-20250425151051.tar.gz",
+        "checksum": "1ea8223e9c23de18c0012cb6b24517c01efa461b7a6b0c2d0dc7ec1de340147b",
+        "contents_checksum": "e066f03715acbdc3efa19c0c9ed01f1e7ce68df3e9c9d5d366f5157d2254ab43",
+        "size": 20124863,
+        "source": "components/google-cloud-sdk-cbt-linux-arm-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2147,16 +1908,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250425151051,
-        "version_string": "1.23.2"
+        "build_number": 20250822133333,
+        "version_string": "1.24.1"
       }
     },
     {
       "data": {
-        "checksum": "12a2d1b2706b3326ffd0d5f5110f7a15d03d11d5cc58fc23e368a3c5c7cb75c1",
-        "contents_checksum": "a12a5eab76fedbd20996e44a42a1aa761a606306c4e5f3d717ca1fd986523bdf",
-        "size": 19629272,
-        "source": "components/google-cloud-sdk-cbt-linux-x86-20250425151051.tar.gz",
+        "checksum": "84ba8e9817f76977d94cc12de74f695aa7b8bdc33827f5a0f3215cd389bcc93c",
+        "contents_checksum": "4df1895d2e80a3df2f02d70536a56efba496807073a828ce53768e014921d704",
+        "size": 20136798,
+        "source": "components/google-cloud-sdk-cbt-linux-x86-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2181,16 +1942,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250425151051,
-        "version_string": "1.23.2"
+        "build_number": 20250822133333,
+        "version_string": "1.24.1"
       }
     },
     {
       "data": {
-        "checksum": "e1a42c0656f9b0200cd119813edccc269b5e29027526394909b1154e4ca9bd98",
-        "contents_checksum": "2b375531c2de09f55ff5120084912c6a7795aa0a4f9397b25bb950e24cfc3a9f",
-        "size": 20936702,
-        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20250425151051.tar.gz",
+        "checksum": "6240af308afe8cbc4490a560bc54495b9633bf430462039b808c2b1d3054b339",
+        "contents_checksum": "9f8f67ac5e810f77b3d88f3b3b0d4ea530d04f9ba7d6a1e3e03ecf1815d60949",
+        "size": 21502228,
+        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2215,16 +1976,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250425151051,
-        "version_string": "1.23.2"
+        "build_number": 20250822133333,
+        "version_string": "1.24.1"
       }
     },
     {
       "data": {
-        "checksum": "01ccd5adc207c53422f92c7973c4ca85e8d44a387605cd8158649bf90659b5ee",
-        "contents_checksum": "796da6bf7de47d95acdce14ae54b9baafe71142201cd6c28255802832c037339",
-        "size": 20079815,
-        "source": "components/google-cloud-sdk-cbt-windows-x86-20250425151051.tar.gz",
+        "checksum": "82b9902bb265b88c0d407c9b69f54857b01077a9c768eeff8ded64b7130b5619",
+        "contents_checksum": "5bbbe5b9420a509237f1247f490338ddd6d52a2aae9dd50e4aa8dacf38a32c89",
+        "size": 20590918,
+        "source": "components/google-cloud-sdk-cbt-windows-x86-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2249,16 +2010,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250425151051,
-        "version_string": "1.23.2"
+        "build_number": 20250822133333,
+        "version_string": "1.24.1"
       }
     },
     {
       "data": {
-        "checksum": "0e09d426115715c33c8a0c4b371531e61bd879481aa0e97b6a1fc0feaf218d74",
-        "contents_checksum": "2c0a4090a17705a50003bc39e422854ab1f5889a8823f90f1ccfac5d2dfa3dc3",
-        "size": 21189304,
-        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20250425151051.tar.gz",
+        "checksum": "1ca368a263a58cfd175fe3e63fd0f19afa6f59ba90d9d9056c0b0a43230af576",
+        "contents_checksum": "72832b3e80a2e3a126f52b839772fe6422a74130f8476fb7c08ab4cafc6c780b",
+        "size": 21765244,
+        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2283,8 +2044,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250425151051,
-        "version_string": "1.23.2"
+        "build_number": 20250822133333,
+        "version_string": "1.24.1"
       }
     },
     {
@@ -2449,10 +2210,10 @@
     },
     {
       "data": {
-        "checksum": "8b4dbc1cb4a0d1217f8283a3057d4ba704fcbe11ba7f2b12dc1c13edb87e2e22",
-        "contents_checksum": "428a9740ee97cc9b8baad30a8ad5271fe2ee46a78f42c60f91e238dd7315c289",
-        "size": 49222535,
-        "source": "components/google-cloud-sdk-cloud-firestore-emulator-20240913204132.tar.gz",
+        "checksum": "ebf8c29adcb8254443c90fa3e9c12243f1dcb81bc181b3fce7fd8ee5ad18ab92",
+        "contents_checksum": "356d405a66225d17cb9f89d5e74ef6764ac7e44c723c3e712d3b89ffe853ba0b",
+        "size": 56206011,
+        "source": "components/google-cloud-sdk-cloud-firestore-emulator-20250808155822.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2470,8 +2231,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20240913204132,
-        "version_string": "1.19.9"
+        "build_number": 20250808155822,
+        "version_string": "1.20.1"
       }
     },
     {
@@ -2775,15 +2536,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "2.16.0"
+        "version_string": "2.18.1"
       }
     },
     {
       "data": {
-        "checksum": "33b5e81feb13982b2f4295a593776c4773335f68061c5d2a5dbb73fb1b39e225",
-        "contents_checksum": "b82e9e694bcdfdda6f8ac5171aad40cd479d352f00b89a50550f5c6f1b6b0f78",
-        "size": 15369091,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-arm-20250502143716.tar.gz",
+        "checksum": "3c9c41cde82fea6de58a93c56bf0bf71b3503dd1c13568d6c0d7220ffa0c6886",
+        "contents_checksum": "3b0cb45e3835b4d8910a40b073950638c88250674e9832c9841974d8394f0c4b",
+        "size": 15594567,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-arm-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2808,16 +2569,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250502143716,
-        "version_string": "2.16.0"
+        "build_number": 20250822133333,
+        "version_string": "2.18.1"
       }
     },
     {
       "data": {
-        "checksum": "f591d6b87958a9a5e743a61ca213425e54c96ea12c50478724fb1c01d060cb74",
-        "contents_checksum": "4395ddb77003339755c22e3fc364a05427de63f4dd36a2a0df1752af83625898",
-        "size": 16139468,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-x86_64-20250502143716.tar.gz",
+        "checksum": "1f79ccec947b934cbf245ad8b4a0d6d6235c398f167c6356d5cda7577524af80",
+        "contents_checksum": "39914a2bbc0666b3c069918911fc03c8f5b1c1616f9a42a880b554ac1c5bbdfb",
+        "size": 16373545,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-x86_64-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2842,16 +2603,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250502143716,
-        "version_string": "2.16.0"
+        "build_number": 20250822133333,
+        "version_string": "2.18.1"
       }
     },
     {
       "data": {
-        "checksum": "ca57b22ef9ebd37d4dce9381c9b5af474e79e9fef2c5adb98a8919ea98d6e54f",
-        "contents_checksum": "ed3de84fa623db0d10d4ff9869d523ef4e9c4a3b6a39591f44a0ef8f9aeff541",
-        "size": 15121895,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-arm-20250502143716.tar.gz",
+        "checksum": "8dbeaadde08b2443cb7c0d18ffbff682dbfabfee2ce9dbe35379b63bb4bb9103",
+        "contents_checksum": "2fe41f9c8aabe2a194b44df6dd02b3511dc3c7c83618e345495a4504a9063445",
+        "size": 15370203,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-arm-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2876,16 +2637,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250502143716,
-        "version_string": "2.16.0"
+        "build_number": 20250822133333,
+        "version_string": "2.18.1"
       }
     },
     {
       "data": {
-        "checksum": "d8c80247548a0a790e1760a1086a7ab5067e21b269714e36778f6ce292448f66",
-        "contents_checksum": "6d79363298e4e1a1b3838d0733b43b7f5b2de26654279e4b98ba3dcf6ce20cf3",
-        "size": 15312811,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86-20250502143716.tar.gz",
+        "checksum": "bb2df6fc40ac5a2e14685fa9c10da5cc035d4efef8460020d93f66a95edc4548",
+        "contents_checksum": "d736231c99437689c385eb2b93ad5ce8a109e754dca5b97de4f3d463aebe70e6",
+        "size": 15556160,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2910,16 +2671,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250502143716,
-        "version_string": "2.16.0"
+        "build_number": 20250822133333,
+        "version_string": "2.18.1"
       }
     },
     {
       "data": {
-        "checksum": "bcacb0a02322b232be903ce7d029352214cea55760308eeeca050de8315aa98e",
-        "contents_checksum": "eb7c331c9cc2161775ebf2b902a1919f4a03eab48d1c414bfd0ec74c56335a68",
-        "size": 16193572,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86_64-20250502143716.tar.gz",
+        "checksum": "f00598644adc93f562c9d1c37e1da52b0c459a5626baacec8d396138c5f094eb",
+        "contents_checksum": "12c0b67babb62155c819e600fd808f4ed0a90fda1912a7dd4961b2c69b8b2a23",
+        "size": 16463005,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86_64-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2944,16 +2705,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250502143716,
-        "version_string": "2.16.0"
+        "build_number": 20250822133333,
+        "version_string": "2.18.1"
       }
     },
     {
       "data": {
-        "checksum": "dddab77499549605d709c15a6bffd74dbaff95caad25f51b574d1a957d213add",
-        "contents_checksum": "5e707ebab17a7dabd3c17c6f02db07baf26ea10d4d8d624285b86acdd40b257b",
-        "size": 15353897,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20250502143716.tar.gz",
+        "checksum": "06b3506b8554e54e1c4450092a7517ccd95f0e0b3b40542258055cdcfc51bfb8",
+        "contents_checksum": "d07fa3671e5950d3f5a2c434174b4fecfff5d35d984f085a8776da2c73a0ecd1",
+        "size": 15591813,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2978,16 +2739,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250502143716,
-        "version_string": "2.16.0"
+        "build_number": 20250822133333,
+        "version_string": "2.18.1"
       }
     },
     {
       "data": {
-        "checksum": "4b10e68c7bc5b6d58d9e498916678128a6b203776f180d1f84ff9b2463c9a02b",
-        "contents_checksum": "5dc54295d3de9f6087e239f87210bfdda4abb70e9c373d96f0781ecd84b7f080",
-        "size": 16064956,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20250502143716.tar.gz",
+        "checksum": "0390b44cf8620edcfc8e278c0565614a2d6dcd199bc1450db9d3a51e4db408de",
+        "contents_checksum": "bf70ee154e7336d53c6d40fe6a4d5bdc5c41c8e5fc3a8bf0353913d782b2be7c",
+        "size": 16323538,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3012,8 +2773,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250502143716,
-        "version_string": "2.16.0"
+        "build_number": 20250822133333,
+        "version_string": "2.18.1"
       }
     },
     {
@@ -3322,15 +3083,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.118.1"
+        "version_string": "1.132.1"
       }
     },
     {
       "data": {
-        "checksum": "34e5709351b7d784dcec4227b47b3b4eaa6f3a8f15135636eb05aba919f23758",
-        "contents_checksum": "a1c8abf6c88e0d3a8ebd47f3850c3b5500ce0a89819fc5e44c4798e5ad13e58a",
-        "size": 93030625,
-        "source": "components/google-cloud-sdk-config-connector-darwin-arm-20240524155722.tar.gz",
+        "checksum": "b22f8c4736dd0d25d71460a9e372c8fa1fa7175447f3a56bdb999496e371bd96",
+        "contents_checksum": "7ef14591096cebacfc002204fab403431bf0433ddbefeeb1519e8141fa606757",
+        "size": 137066450,
+        "source": "components/google-cloud-sdk-config-connector-darwin-arm-20250718154810.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3355,16 +3116,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240524155722,
-        "version_string": "1.118.1"
+        "build_number": 20250718154810,
+        "version_string": "1.132.1"
       }
     },
     {
       "data": {
-        "checksum": "d5be87f40407d484fe3a7af51da3fecaf8760cbe75d84fd2ad508d0f82dcec72",
-        "contents_checksum": "b84e55a8a76aebcb792f4c43a29679fa8b486c8768bda279ff5b418fa18b3bbe",
-        "size": 97180772,
-        "source": "components/google-cloud-sdk-config-connector-darwin-x86_64-20240524155722.tar.gz",
+        "checksum": "ff14205f4b19452a7aeb146012c16965bc1134057b7bed956c87ecaabb3ea46f",
+        "contents_checksum": "4a1f014730ded6fb849eca325565886c099abaf00c11016449ab69498bedfcc9",
+        "size": 142910144,
+        "source": "components/google-cloud-sdk-config-connector-darwin-x86_64-20250718154810.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3389,16 +3150,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240524155722,
-        "version_string": "1.118.1"
+        "build_number": 20250718154810,
+        "version_string": "1.132.1"
       }
     },
     {
       "data": {
-        "checksum": "a0698596420502c55bf09ecd68db53217e1b3e64bfad522eb8e4c2c67c8a6610",
-        "contents_checksum": "998d2544b37dd4dbaffc9e3a90191b500edd4b49157a77e024c187b16547b3d9",
-        "size": 90082586,
-        "source": "components/google-cloud-sdk-config-connector-linux-arm-20240524155722.tar.gz",
+        "checksum": "4650f6f7bee55be7c658169d06cea930baad8ac887860afa972e0e8c5d8f7987",
+        "contents_checksum": "b7f71ec88eae09bb90ad79abdf54eac3472262d6fa36b5159c809603cb1dfac3",
+        "size": 131661682,
+        "source": "components/google-cloud-sdk-config-connector-linux-arm-20250718154810.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3423,16 +3184,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240524155722,
-        "version_string": "1.118.1"
+        "build_number": 20250718154810,
+        "version_string": "1.132.1"
       }
     },
     {
       "data": {
-        "checksum": "3b7988660b12c41ea98cdb1c0a8230c03a113d20b6ffde586d9bc3f4f66b421d",
-        "contents_checksum": "72c7d8ea234d7ed6b6910709d08113da6f215945bc8fccf410ec546ee088353a",
-        "size": 95472847,
-        "source": "components/google-cloud-sdk-config-connector-linux-x86_64-20240524155722.tar.gz",
+        "checksum": "f3e9de0c32c3581be2b88a97f38a2c4f9218e8bd3e969527e5579f8c381060a1",
+        "contents_checksum": "dbd5e1ad338d74d593cddb3fb2d5334f650a1c208c7204b8a7af223e2bc837ec",
+        "size": 139721765,
+        "source": "components/google-cloud-sdk-config-connector-linux-x86_64-20250718154810.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3457,16 +3218,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240524155722,
-        "version_string": "1.118.1"
+        "build_number": 20250718154810,
+        "version_string": "1.132.1"
       }
     },
     {
       "data": {
-        "checksum": "0300fc4eac0f70400384cc5fdea19166ffb9b44d874ea6c32205e6f3975a4a0e",
-        "contents_checksum": "ccba2ee9abc014d84b2404f34518c10913eb20fa19d5f7c996cd73d89fea42dd",
-        "size": 96121234,
-        "source": "components/google-cloud-sdk-config-connector-windows-x86_64-20240524155722.tar.gz",
+        "checksum": "dfb99d694cb4cc3ee28e5960f4c149a8e3ee3b3df6c99f0b5f4be7c09edeb0b3",
+        "contents_checksum": "a0bb09b505bd2e2a599dcf0c8b845fe9775cf7b2a7b7cf3c791487456b7ea967",
+        "size": 140629660,
+        "source": "components/google-cloud-sdk-config-connector-windows-x86_64-20250718154810.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3491,16 +3252,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20240524155722,
-        "version_string": "1.118.1"
+        "build_number": 20250718154810,
+        "version_string": "1.132.1"
       }
     },
     {
       "data": {
-        "checksum": "1d4e33ab458818917aebbd64a7ed963b002bfddde947484b7ed16cc4ff6bfaf5",
-        "contents_checksum": "752821c3d4cfd583e63dd0066bb6daeb39cd4cc0d4fbb474fa88251c57e53206",
-        "size": 22984662,
-        "source": "components/google-cloud-sdk-core-20250627154417.tar.gz",
+        "checksum": "183e7b991bef28f996ddd4756fd6bbb1d4b016785784302086e51645f67de093",
+        "contents_checksum": "b95b229e401e5e5233ffa03527c6ff366d79937c54d318290dccc266343d54a3",
+        "size": 23364799,
+        "source": "components/google-cloud-sdk-core-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3522,8 +3283,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "2025.06.27"
+        "build_number": 20250829143545,
+        "version_string": "2025.08.29"
       }
     },
     {
@@ -4609,10 +4370,10 @@
     },
     {
       "data": {
-        "checksum": "6ea5d564f4e87b20d3bddfd29475c536cdb75c56ae03103f6f0f1b0f431f8ba6",
-        "contents_checksum": "f2126ae4fe1b95c9e7fc0736f5ff59d9e6411aa3275b395438c5fdf72d336fc8",
-        "size": 8223523,
-        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20250627154417.tar.gz",
+        "checksum": "c547eece94ddf0319033bd9e8e514e8512aa2fa235a5d43e7714f8a87df5ee77",
+        "contents_checksum": "aa827e360c1691ee7000f5093471901d645aaab6507610e9beffe44ac75e8316",
+        "size": 8351830,
+        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4638,7 +4399,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250627154417,
+        "build_number": 20250829143545,
         "version_string": ""
       }
     },
@@ -5042,15 +4803,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.20.840"
+        "version_string": "1.20.851"
       }
     },
     {
       "data": {
-        "checksum": "6a535bbac66c704e8e080d2b84ef9cbd1db9fbfca6511d109318c0db0d83f50b",
-        "contents_checksum": "59c374ae3d319a922b39210cf40355a9b7003c36c2f255fbb4c797943efd85c3",
-        "size": 26105210,
-        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20250620144631.tar.gz",
+        "checksum": "41ec5fec7999dfa690e7f490ba898f38088d1d07a52f83241494163b233df800",
+        "contents_checksum": "0df072df194fca6c466838078a7ceb307c75b0239f7330fbd2725b0e08c9a1be",
+        "size": 27659333,
+        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20250801150402.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5075,16 +4836,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250620144631,
-        "version_string": "1.20.840"
+        "build_number": 20250801150402,
+        "version_string": "1.20.851"
       }
     },
     {
       "data": {
-        "checksum": "08c324fc4f2d0e065e2e19be20b2738d0dfccf79b525cda110c9dc569dd48f4c",
-        "contents_checksum": "18f3b5572e8398f805d1a946896191242326b9699fb7454221714cd348bfed86",
-        "size": 27668902,
-        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20250620144631.tar.gz",
+        "checksum": "63618d99a0a9649a93f76aa47cec289934fe7df77f99920b4d3d70ba0c944ec4",
+        "contents_checksum": "a3baf0988370e9e75fed5b7900a85ca1cf819496029619d8474142647ba6d8f9",
+        "size": 29251240,
+        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20250801150402.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5109,16 +4870,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250620144631,
-        "version_string": "1.20.840"
+        "build_number": 20250801150402,
+        "version_string": "1.20.851"
       }
     },
     {
       "data": {
-        "checksum": "38a6d56981f2558271d6f99cb21320557004b4547be540502a09b1939bacea98",
-        "contents_checksum": "fcf6cf1f2514481fd9ea1c3cb7cb9cc180d4bdf8564addfdb79a92d7f1c5a4fc",
-        "size": 24615117,
-        "source": "components/google-cloud-sdk-istioctl-linux-arm-20250620144631.tar.gz",
+        "checksum": "a897cbfa885200ee3cf77dfa47dcb90b9dc2de1b6d51ca37472d62d2a2c3f179",
+        "contents_checksum": "407046938066f6ac74510281c00e934a2efa15072a5806c7767bc3ff90e95c17",
+        "size": 25824534,
+        "source": "components/google-cloud-sdk-istioctl-linux-arm-20250801150402.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5143,16 +4904,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250620144631,
-        "version_string": "1.20.840"
+        "build_number": 20250801150402,
+        "version_string": "1.20.851"
       }
     },
     {
       "data": {
-        "checksum": "30e19562ed7f120b9889a06516eec647d36a33285a20a525f81494eeb5cb33c7",
-        "contents_checksum": "84dd21ead564b4bb5c9916a50e66633ec768f0d2e3caa2e8ee58f4c0b060e6b0",
-        "size": 26939876,
-        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20250620144631.tar.gz",
+        "checksum": "577a637648c56849e378444fc9e2dbde1a90725374bb68b30cde13e02a36b6bd",
+        "contents_checksum": "2c9b03ff136b58c69d68a958871686c1b1af49206119aef123c99165b72911ab",
+        "size": 28207683,
+        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20250801150402.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5177,8 +4938,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250620144631,
-        "version_string": "1.20.840"
+        "build_number": 20250801150402,
+        "version_string": "1.20.851"
       }
     },
     {
@@ -5351,10 +5112,10 @@
     },
     {
       "data": {
-        "checksum": "8fd09ca41403368bb9dc8a1a7e04fdb184182f988457899ff8b32dd563319a81",
-        "contents_checksum": "4c90acf4e869c9d3e649dfc341dcb79b0aa02fe8548bb2838d106a4787d16285",
-        "size": 36864,
-        "source": "components/google-cloud-sdk-kubectl-20250502143716.tar.gz",
+        "checksum": "9f9d4881468e4a01c832471dac877b9ae6d7a649bddaff220810e15bded90131",
+        "contents_checksum": "5532802d02c18010f2b7c13dc802282ff6d682b451b7d9d725d7a59099503598",
+        "size": 36979,
+        "source": "components/google-cloud-sdk-kubectl-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5379,16 +5140,16 @@
       "platform": {},
       "platform_required": true,
       "version": {
-        "build_number": 20250502143716,
-        "version_string": "1.32.4"
+        "build_number": 20250829143545,
+        "version_string": "1.33.4"
       }
     },
     {
       "data": {
-        "checksum": "1690452a54d93c496203b687da2767f02470a5f7925dda6109e9c2fd8946cce9",
-        "contents_checksum": "61a18902ef853a0b29d4e198368c244a4943c58add01a6182162a61900abf67f",
-        "size": 124153356,
-        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20250627154417.tar.gz",
+        "checksum": "34365c0e580034ae506714c5aca963ab4eec01bd7f41efa3ba199460aeeb882d",
+        "contents_checksum": "ffabc6548f3e3493426cf0004533e785f39e4280a66cdc21ec8227881e9dc837",
+        "size": 110205280,
+        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5414,16 +5175,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "1.32.4"
+        "build_number": 20250829143545,
+        "version_string": "1.33.4"
       }
     },
     {
       "data": {
-        "checksum": "766bbb0e4461041de3f4e240a1242731e73ae4cb3fd99e79cdf50b6820ad5728",
-        "contents_checksum": "a537e610ca2167d1cc26b94f09159d087cd9c8b531b043fbce9b130382ca1cd8",
-        "size": 132979994,
-        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20250627154417.tar.gz",
+        "checksum": "b162a6ff7817c8ab1daccff9d1ba2777b89cc19ef5ba3ec2798adf4b8aa6633e",
+        "contents_checksum": "e5f2698c892a6f85e8e8f04acc54b12a7ec4d426b15b85bcb852fb1c62468b25",
+        "size": 118098583,
+        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5449,16 +5210,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "1.32.4"
+        "build_number": 20250829143545,
+        "version_string": "1.33.4"
       }
     },
     {
       "data": {
-        "checksum": "4c0a82ff686efa478852e436caffe6dfa6ff26fe2eebd998da08d618522a576f",
-        "contents_checksum": "8a101ea76f8cfaf2af774e32894eeb4a1571dc26fb44b5856c2fc2e2dbc2c6b1",
-        "size": 122774451,
-        "source": "components/google-cloud-sdk-kubectl-linux-arm-20250627154417.tar.gz",
+        "checksum": "6e289a12972baa3abca97a6ee696c0c95ab43c523056efe468543f8db9359414",
+        "contents_checksum": "715ec2b0bbb12566e796326faaeb6699450a2ed5dc4fab7112bd848f081f04be",
+        "size": 109683278,
+        "source": "components/google-cloud-sdk-kubectl-linux-arm-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5484,16 +5245,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "1.32.4"
+        "build_number": 20250829143545,
+        "version_string": "1.33.4"
       }
     },
     {
       "data": {
-        "checksum": "fd3f6f76b4a02e90b069a384d85c49e4c8c1e91ebd055e0c9d45bf3fa1e5db97",
-        "contents_checksum": "70c536fbf7c5992c2775a038c8e3860e9a2eb3f77fbd6d641ea5c1b1aebb963c",
-        "size": 120481861,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86-20250627154417.tar.gz",
+        "checksum": "30bb641aea2916c98b3612901677f3e6cc1848c304965086b6bd945d7e73be5e",
+        "contents_checksum": "fb542e67d19a45cabc63f8e41c029e8122a8c57a3d32f775bf844ea86807653f",
+        "size": 107065034,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5519,16 +5280,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "1.32.4"
+        "build_number": 20250829143545,
+        "version_string": "1.33.4"
       }
     },
     {
       "data": {
-        "checksum": "8e35b176985f089345ebc13b7d0b09898f37586a3ecfd76c65fd9f8e8935354a",
-        "contents_checksum": "5ad77efdbd9babc8fed39a48265e50773694002d2d20dc5b32b7b90853433069",
-        "size": 130324723,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20250627154417.tar.gz",
+        "checksum": "b0c67b9bae937edb74da0aa9e77ec3369f1a50c2d1be2788bf6b0078cfd923ad",
+        "contents_checksum": "d040a24a73eeecb598803bfc3ae6c8b6458059a366cd7f7df8f6322d70efbbac",
+        "size": 115757628,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5554,8 +5315,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "1.32.4"
+        "build_number": 20250829143545,
+        "version_string": "1.33.4"
       }
     },
     {
@@ -5764,10 +5525,10 @@
     },
     {
       "data": {
-        "checksum": "ec75a585faa96888d2c2d121ae8d9ef0184d507cd53dda7e6e343291b2b48936",
-        "contents_checksum": "b2bc07ae992fc7bb4fd6fc2e566710b4475c09bc3eabff816cf63e021927b4c1",
-        "size": 126544613,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86-20250627154417.tar.gz",
+        "checksum": "25ae884a4c13902b10d7107aac5352ea31cb94fef3616b4f6354955e96a9d535",
+        "contents_checksum": "8bb00fefc6a64e3f314e5df9149bc18ebfea88d189ddfc6033162e96159276f7",
+        "size": 112438836,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5795,16 +5556,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "1.32.4"
+        "build_number": 20250829143545,
+        "version_string": "1.33.4"
       }
     },
     {
       "data": {
-        "checksum": "dcd27cc055151111229304cb435579e245c337561966afebfd0ff08f99ee8863",
-        "contents_checksum": "00a333cef194545d19f20ed3a1e495b7e31c0f6324bb7087506a4c23401d885e",
-        "size": 133832607,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20250627154417.tar.gz",
+        "checksum": "ecb8ad26317674f75dfc41fa685172e5a365c1be10a207a1308802a4a1ec443a",
+        "contents_checksum": "05ebf013282d3ade647cd75f2ef385e8b0cd37bf6021a85eb486c4bca12d96ae",
+        "size": 118866788,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5832,8 +5593,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "1.32.4"
+        "build_number": 20250829143545,
+        "version_string": "1.33.4"
       }
     },
     {
@@ -6633,15 +6394,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.21.1-rc.1"
+        "version_string": "1.22.0-rc.1"
       }
     },
     {
       "data": {
-        "checksum": "cbb3b63ed4d23dd64ca4a2411b283f24cf63f366c15b0f98991ccc21ffb0b56b",
-        "contents_checksum": "2199cbbe09d896baddf32b81574d92d97fe07e5b8e54c7d6e9ae2edd696d8e2d",
-        "size": 35118248,
-        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20250530172306.tar.gz",
+        "checksum": "d0efefec8f3c2d6f080f30f853ed26da02e0d6a7c454c523186b1daed7efd79a",
+        "contents_checksum": "57b902d3eddd8dc4cbabf25bb181d3d126dac9b5b4ab2148e2c7a23abd0735d4",
+        "size": 36899085,
+        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6666,16 +6427,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "1.21.1-rc.1"
+        "build_number": 20250829143545,
+        "version_string": "1.22.0-rc.1"
       }
     },
     {
       "data": {
-        "checksum": "835b3525670b633a7bd592d4b5adc9fb8901db68cd0215b80f099770bdf87700",
-        "contents_checksum": "160ffdba6ced3523be35585431b4511d269a39d40c2c59666dce80c9a755150b",
-        "size": 34933337,
-        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20250530172306.tar.gz",
+        "checksum": "13290f7de346179d44c44e1f0ffe5103639852cf5e2cec1480565aec40950a9e",
+        "contents_checksum": "82565f87a8f246c81dfe0d1de26bd21e595aa52c92d106e7165b1fbd90f8f48d",
+        "size": 36711665,
+        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6700,8 +6461,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "1.21.1-rc.1"
+        "build_number": 20250829143545,
+        "version_string": "1.22.0-rc.1"
       }
     },
     {
@@ -6910,7 +6671,6 @@
     },
     {
       "dependencies": [
-        "appctl",
         "kpt",
         "kustomize",
         "nomos"
@@ -7017,10 +6777,10 @@
     },
     {
       "data": {
-        "checksum": "9ddea582a739853664119864700c13651615be5e06a27095a4c46be6d89306a0",
-        "contents_checksum": "f75c58ad281ef11be814455ee2f00aa822a776c89ec75b81b7c4a01955bb169d",
-        "size": 65442887,
-        "source": "components/google-cloud-sdk-pubsub-emulator-20250606142749.tar.gz",
+        "checksum": "b6397d282a608a2f91810d239a3ac4e5b9233cffac88f984046fb02692238bfb",
+        "contents_checksum": "1071ba8f331148cb1b9c04146d031aef8e0dd21760e78a2d7cccccbc609fddb8",
+        "size": 51527284,
+        "source": "components/google-cloud-sdk-pubsub-emulator-20250725161220.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7038,8 +6798,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250606142749,
-        "version_string": "0.8.20"
+        "build_number": 20250725161220,
+        "version_string": "0.8.22"
       }
     },
     {
@@ -7076,15 +6836,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.1.5"
+        "version_string": "0.1.7"
       }
     },
     {
       "data": {
-        "checksum": "0f422ad33327d44f02bfe530da3f6cb631b4b6d1cd0c0d639e4ed001a61098af",
-        "contents_checksum": "5ab02a0547c301101d71e60fde8bfbb3631b55b364977e6da501f3fce914c3e7",
-        "size": 7618989,
-        "source": "components/google-cloud-sdk-run-compose-darwin-arm-20250627154417.tar.gz",
+        "checksum": "582d2f5f1a9d90146ce13eb2b21d26adb5bc3841bb0aa452f41257ae01642539",
+        "contents_checksum": "2498a2d9ced76a4c77d4a78b9bb47f9b061dbda90f01ca8df656637abba9a998",
+        "size": 7623482,
+        "source": "components/google-cloud-sdk-run-compose-darwin-arm-20250801150402.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7109,16 +6869,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "0.1.5"
+        "build_number": 20250801150402,
+        "version_string": "0.1.7"
       }
     },
     {
       "data": {
-        "checksum": "e92f922e6f62ef4a4ace1ccfc704e0a559809a5881f6b471e71dbe971ca6084e",
-        "contents_checksum": "0a968cf6ab98701446f04b6f06ac7fe957dc2b959497ff7b5389bbfe0db7b29e",
-        "size": 8075540,
-        "source": "components/google-cloud-sdk-run-compose-darwin-x86_64-20250627154417.tar.gz",
+        "checksum": "bc3bb2a57c7c12d0aafd281a671a6906bd0e9aafd5bfb2850e741fed07b36c32",
+        "contents_checksum": "17af7272ee983d7020c6c5d4e012c3faba4abb369f2138d09fb2d87f9707872b",
+        "size": 8077931,
+        "source": "components/google-cloud-sdk-run-compose-darwin-x86_64-20250801150402.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7143,16 +6903,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "0.1.5"
+        "build_number": 20250801150402,
+        "version_string": "0.1.7"
       }
     },
     {
       "data": {
-        "checksum": "9fb11cb25cfff0d30d0fe94a7eb0521dc425fd32d6a5c978620c0c7b687ba7a8",
-        "contents_checksum": "4fbb6a65d98aeda412e7ff44e2667d1a30cb02f9eedbe9790c6869236ba6c24d",
-        "size": 7265974,
-        "source": "components/google-cloud-sdk-run-compose-linux-arm-20250627154417.tar.gz",
+        "checksum": "3d139c34f811d0d6de557279718e65d6bca963d26fafad86697aaffe689a37a1",
+        "contents_checksum": "1e07a38f45eb8edff15fb7317623df64cb2e25e8e6172c571d02ae02b9da6bc0",
+        "size": 7274424,
+        "source": "components/google-cloud-sdk-run-compose-linux-arm-20250801150402.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7177,16 +6937,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "0.1.5"
+        "build_number": 20250801150402,
+        "version_string": "0.1.7"
       }
     },
     {
       "data": {
-        "checksum": "4fc6049012cd1e2df08db39324074c3e55429097ad59c9744fa2d40a00bb8100",
-        "contents_checksum": "6b6976efcd2053c364e16348b4a4aeb548f72e80f44681a395b1d5d3c5f80100",
-        "size": 7950180,
-        "source": "components/google-cloud-sdk-run-compose-linux-x86-20250627154417.tar.gz",
+        "checksum": "79628b0b0027517a756803d2ffb91eb6702adec7384cab707725adcb3f32a101",
+        "contents_checksum": "10bd30f5326834779ae33a2d4dc00fb3a7e15a701d33bc52b95c50995784bfae",
+        "size": 7956011,
+        "source": "components/google-cloud-sdk-run-compose-linux-x86-20250801150402.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7211,16 +6971,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "0.1.5"
+        "build_number": 20250801150402,
+        "version_string": "0.1.7"
       }
     },
     {
       "data": {
-        "checksum": "4cdebcdc61c0cb2cbc8fbb7b8931bed9035451ae9c36caf006e0f22130d7d073",
-        "contents_checksum": "16629584e828685db7411511b8df704c0a8d882a4a1afc0689adacc0ba117c0b",
-        "size": 7950166,
-        "source": "components/google-cloud-sdk-run-compose-linux-x86_64-20250627154417.tar.gz",
+        "checksum": "2edaec731d2937ee3609b8fdd7b45fd9f04e4c85cd589b5257d76975b316fb14",
+        "contents_checksum": "d07340c36ada32241d42a5b86b083446db47c62de1ce80c04bcf10190f2983d9",
+        "size": 7956103,
+        "source": "components/google-cloud-sdk-run-compose-linux-x86_64-20250801150402.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7245,16 +7005,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "0.1.5"
+        "build_number": 20250801150402,
+        "version_string": "0.1.7"
       }
     },
     {
       "data": {
-        "checksum": "c4395ef683718ca5418685077368a704a5d71d5f1631fc1ef68051b14eecd46a",
-        "contents_checksum": "cb0680cf6605eb97b7c781727bfa845fda7d984caedb0b33dffcda85facae1a8",
-        "size": 8136373,
-        "source": "components/google-cloud-sdk-run-compose-windows-x86-20250627154417.tar.gz",
+        "checksum": "2b7b4d1c2928a93d0469a042ee6a0a458e29bf2841d4e8fddb45a3f3fff767af",
+        "contents_checksum": "bc758d7667d295dcd918bc79d542c8109adf8808636db9517cb96e8fd21886a0",
+        "size": 8141510,
+        "source": "components/google-cloud-sdk-run-compose-windows-x86-20250801150402.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7279,16 +7039,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "0.1.5"
+        "build_number": 20250801150402,
+        "version_string": "0.1.7"
       }
     },
     {
       "data": {
-        "checksum": "3c506de46e891a47da8c5724375cf880dceee84798cbb9069e7900185f1cb7ec",
-        "contents_checksum": "cb0680cf6605eb97b7c781727bfa845fda7d984caedb0b33dffcda85facae1a8",
-        "size": 8136376,
-        "source": "components/google-cloud-sdk-run-compose-windows-x86_64-20250627154417.tar.gz",
+        "checksum": "bb19fbd557ebe01c482bd41ffce159b5a11389856263634da8c46eee775f0e56",
+        "contents_checksum": "bc758d7667d295dcd918bc79d542c8109adf8808636db9517cb96e8fd21886a0",
+        "size": 8141513,
+        "source": "components/google-cloud-sdk-run-compose-windows-x86_64-20250801150402.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7313,8 +7073,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "0.1.5"
+        "build_number": 20250801150402,
+        "version_string": "0.1.7"
       }
     },
     {
@@ -7558,15 +7318,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.0.0"
+        "version_string": "1.0.2"
       }
     },
     {
       "data": {
-        "checksum": "1e85b8819e3a7d5373707fd1ace7c13aa9f9a4c5e74b8e8101c6685e2e3d55df",
-        "contents_checksum": "98ab7bef05a98221baec7e78dda795a7738208f706470dc6bc57551afeb9142a",
-        "size": 12730911,
-        "source": "components/google-cloud-sdk-spanner-cli-darwin-arm-20250620144631.tar.gz",
+        "checksum": "a80474de4508b7fd53c416ae8c8e51e374d87b4ccfe3518946e3e269106978ac",
+        "contents_checksum": "1c4795c122a3e420a7dc1a2917d0b63a7373b6df5ccb16d852919a6443a076b7",
+        "size": 12860099,
+        "source": "components/google-cloud-sdk-spanner-cli-darwin-arm-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7591,16 +7351,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250620144631,
-        "version_string": "1.0.0"
+        "build_number": 20250822133333,
+        "version_string": "1.0.2"
       }
     },
     {
       "data": {
-        "checksum": "50edc3f309a4516d3dc418fa85309f8d6221539b5912b54d223018e12bcc858d",
-        "contents_checksum": "6efcb266dcb164a14b2d614e6801aaec682e8919a5c8f4e178f6e02316f88218",
-        "size": 13044243,
-        "source": "components/google-cloud-sdk-spanner-cli-darwin-x86_64-20250620144631.tar.gz",
+        "checksum": "d78a7b9437a6e80d500f26722fe861f235585c74ceae28630ef26b6d95942ea2",
+        "contents_checksum": "fc14dd12a4ebfdd6e7f0f6fc73d82415496774baa122ca20e50404c43ac41bf7",
+        "size": 13161247,
+        "source": "components/google-cloud-sdk-spanner-cli-darwin-x86_64-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7625,16 +7385,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250620144631,
-        "version_string": "1.0.0"
+        "build_number": 20250822133333,
+        "version_string": "1.0.2"
       }
     },
     {
       "data": {
-        "checksum": "80d1ea43f2fa7e70fcfdf94f6f32412b06cda7254f316fe7593bb02f53e29a92",
-        "contents_checksum": "77fe3fb5df1bb9e818bf1855ea4b471a2921fc4536ea496a773aa478a56c4d3c",
-        "size": 12057272,
-        "source": "components/google-cloud-sdk-spanner-cli-linux-arm-20250620144631.tar.gz",
+        "checksum": "287c777f34171a7e2d13c03f2a6ee230b8aaebc19058b7d4c979d602904a61b9",
+        "contents_checksum": "f7f4efdb37badff5827b9ab7741a66fd3020b09cae1a23775a67042671134687",
+        "size": 12200497,
+        "source": "components/google-cloud-sdk-spanner-cli-linux-arm-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7659,16 +7419,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250620144631,
-        "version_string": "1.0.0"
+        "build_number": 20250822133333,
+        "version_string": "1.0.2"
       }
     },
     {
       "data": {
-        "checksum": "6b1143b01803cb95e2e1d7671d9d1143db308b02f6b31995360bb566bb832e54",
-        "contents_checksum": "858a283a05f94c7edb7376203bac1150842489e8a71fbe9d8b833291272fd785",
-        "size": 13048603,
-        "source": "components/google-cloud-sdk-spanner-cli-linux-x86_64-20250620144631.tar.gz",
+        "checksum": "48aa0d53ced699700fc0cbd06df325e351d57c6b84e703093670ce7d215813a6",
+        "contents_checksum": "0dc44ae1556d795050292fef72b1dd25925177e4e107d01d9dd25441349219e0",
+        "size": 13190167,
+        "source": "components/google-cloud-sdk-spanner-cli-linux-x86_64-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7693,16 +7453,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250620144631,
-        "version_string": "1.0.0"
+        "build_number": 20250822133333,
+        "version_string": "1.0.2"
       }
     },
     {
       "data": {
-        "checksum": "f1f1364f20281dac23ba79e7bd70095e4bc894dc96316b606101df4302aa20fd",
-        "contents_checksum": "bc7c10be794d1cbdb81b66dda4c7f59433b0c4bc394852eabe7f26b5e9a9fc79",
-        "size": 13238197,
-        "source": "components/google-cloud-sdk-spanner-cli-windows-x86_64-20250620144631.tar.gz",
+        "checksum": "e01aea1ac2389e2a32e305376d53fbd0500402d9959fe2db06084441affebc79",
+        "contents_checksum": "f98520c4bf8a26fa1f8f881ad0ee6e3bc1787b6e3aeb7e2b28d920c9025ef22e",
+        "size": 13353068,
+        "source": "components/google-cloud-sdk-spanner-cli-windows-x86_64-20250822133333.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7727,8 +7487,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250620144631,
-        "version_string": "1.0.0"
+        "build_number": 20250822133333,
+        "version_string": "1.0.2"
       }
     },
     {
@@ -7755,15 +7515,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.10.0"
+        "version_string": "3.15.0"
       }
     },
     {
       "data": {
-        "checksum": "adf76aca6d1fd145f5ceaad4b0723c5d6c0cbeece3e99a8061c191c14d0cf302",
-        "contents_checksum": "b98d5d620e04335604b94684ba77590ad5189039087836556c5efd1e944ea978",
-        "size": 30429718,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20250620144631.tar.gz",
+        "checksum": "bb135090c8c191434faa52528b88a729707f3c1d930040dd70bc126163fafc03",
+        "contents_checksum": "ae46c822e2484dc18ba0b478020999b3335632679bd43b0e9a7f742b289e2344",
+        "size": 30835273,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7788,8 +7548,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250620144631,
-        "version_string": "3.10.0"
+        "build_number": 20250829143545,
+        "version_string": "3.15.0"
       }
     },
     {
@@ -8053,10 +7813,10 @@
     },
     {
       "data": {
-        "checksum": "f308782f7c94c3ab30d8f4e6c74031e24334ea0f354c1a3430ef3fff46b9dafa",
-        "contents_checksum": "eb8599ab76e6da999ecd9fa905b20000bc4b911998366209a210f2210c796651",
-        "size": 59809250,
-        "source": "components/google-cloud-sdk-tests-20250627154417.tar.gz",
+        "checksum": "c289b9b64fab6bd1eafccbe02ce90b12a789d8c1c5fa27ca7e58578507daec16",
+        "contents_checksum": "3dcc5f876d713bb620c9bde3ef766837430eb0ffe7de334b30fc12b2b9483a8b",
+        "size": 60188760,
+        "source": "components/google-cloud-sdk-tests-20250829143545.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -8074,8 +7834,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250627154417,
-        "version_string": "2025.06.27"
+        "build_number": 20250829143545,
+        "version_string": "2025.08.29"
       }
     }
   ],
@@ -8094,11 +7854,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20250627154417,
+  "revision": 20250829143545,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "529.0.0"
+  "version": "537.0.0"
 }
diff --git a/pkgs/by-name/go/google-cloud-sdk/data.nix b/pkgs/by-name/go/google-cloud-sdk/data.nix
index 0171f676c0f8..a25696b75c3e 100644
--- a/pkgs/by-name/go/google-cloud-sdk/data.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/data.nix
@@ -1,27 +1,27 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "529.0.0";
+  version = "537.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-529.0.0-linux-x86_64.tar.gz";
-      sha256 = "0sxih3rzr9hlzzzw37pnbr9q09qfyac42qxn4nf6agl3wlwqq0xr";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-537.0.0-linux-x86_64.tar.gz";
+      sha256 = "08221f1alz5ss5fvqdj30k7c98l15gkzidhgj2fhlw5xwi7dp3cn";
     };
     x86_64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-529.0.0-darwin-x86_64.tar.gz";
-      sha256 = "1sfk07z9bs99kypfn0wjlw0j7zdyc5bfzl712fbsw6zx5yr4s96j";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-537.0.0-darwin-x86_64.tar.gz";
+      sha256 = "0my8vbdyf4iy7qry8vzhb0wmzlbqz7h891rw3vzhjcrksaa4xahn";
     };
     aarch64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-529.0.0-linux-arm.tar.gz";
-      sha256 = "1av7ilxvlwj1hgsjqz1g82r8wsnx0qnp8nk6iqj94s51blvqc777";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-537.0.0-linux-arm.tar.gz";
+      sha256 = "16zj9xx3mgldz0a9l45pw2l0gwkb9vfdv7s93v81pmz2jx5hd0d6";
     };
     aarch64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-529.0.0-darwin-arm.tar.gz";
-      sha256 = "1klzp0csslpnr7gc5l3g5hp33afsd93v6v6d2aj3m4lpa939iz3m";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-537.0.0-darwin-arm.tar.gz";
+      sha256 = "0h5ldp6gw7mk7m9jljl1lvvz7sxkrssyy0w3zag5c1lbb7fb9r60";
     };
     i686-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-529.0.0-linux-x86.tar.gz";
-      sha256 = "1ss9a3vqp0j1v9h46ir3a51v4vpr2glfiww4f93cp2wjz5aq6m10";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-537.0.0-linux-x86.tar.gz";
+      sha256 = "0sgnnspjhsk4ydkq7x7gcnw19dbf66cq1rrwr0r1r97953k8rhvj";
     };
   };
 }
