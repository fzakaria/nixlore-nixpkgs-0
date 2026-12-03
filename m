From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloakPlugins.apple-identity-provider-keycloak: 1.17.0 -> 1.18.0
Date: Thu, 03 Dec 2026 19:33:13 +0000
Message-ID: <597184.patch.4d81164b633b@nixpkgs.nixlore.dev>
In-Reply-To: <597184@nixpkgs.nixlore.dev>
References: <597184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597184/commits/4d81164b633b02f69c62f36dc22c59b91af229f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               |    4 +-
 .../deps.json                                 | 1568 +++++++++--------
 2 files changed, 822 insertions(+), 750 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/apple-identity-provider-keycloak/default.nix b/pkgs/by-name/ke/keycloak/apple-identity-provider-keycloak/default.nix
index 7bda6aa7651c..e033d2112f4a 100644
--- a/pkgs/by-name/ke/keycloak/apple-identity-provider-keycloak/default.nix
+++ b/pkgs/by-name/ke/keycloak/apple-identity-provider-keycloak/default.nix
@@ -10,13 +10,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "apple-identity-provider-keycloak";
-  version = "1.17.0";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "klausbetz";
     repo = "apple-identity-provider-keycloak";
     tag = finalAttrs.version;
-    hash = "sha256-0/uHQwgyHwy+5ynRHs0ot0iIBVUckEs65YxkWLQNgbY=";
+    hash = "sha256-c5MoIPmjG+Szbwm3jpV1SgfUAa/yKkhnjwAFpMrTQeQ=";
   };
 
   nativeBuildInputs = [ gradle ];
diff --git a/pkgs/by-name/ke/keycloak/apple-identity-provider-keycloak/deps.json b/pkgs/by-name/ke/keycloak/apple-identity-provider-keycloak/deps.json
index b8c6df951b03..f40f66f3690b 100644
--- a/pkgs/by-name/ke/keycloak/apple-identity-provider-keycloak/deps.json
+++ b/pkgs/by-name/ke/keycloak/apple-identity-provider-keycloak/deps.json
@@ -6,119 +6,238 @@
    "jar": "sha256-d53h2I8XNIbw6p8bS3d5lwrCGnrUmyoDcPX5m23+9yw=",
    "pom": "sha256-VM++dai2e/vf/1mf+be016mun7h1GQHKu9f1+OTbxL0="
   },
-  "com/fasterxml#classmate/1.7.0": {
-   "jar": "sha256-y4aPIxxczrideV6gDm4bepO49Kwc4di+dt3jIt/0oEY=",
-   "pom": "sha256-ZHEa3vDskvH2zap7LqwGsuVmekppkez7i/rEZoHVuTE="
-  },
   "com/fasterxml#oss-parent/56": {
    "pom": "sha256-/UkfeIV0JBBtLj1gW815m1PTGlZc3IaEY8p+h120WlA="
   },
-  "com/fasterxml#oss-parent/65": {
-   "pom": "sha256-2wuaUmqeMDxjuptYSWicYfs4kkf6cjEFS5DgvwC0MR4="
-  },
   "com/fasterxml#oss-parent/69": {
    "pom": "sha256-OFbVhKqhyOM86UxnJE9x9vcFOKJZ/+jngXYbn6qth18="
   },
-  "com/fasterxml/jackson#jackson-base/2.19.0": {
-   "pom": "sha256-Noz4ykJkRni737F6sUfJC8QyWaWZUJfD8cT7au9Mdcg="
+  "com/fasterxml#oss-parent/70": {
+   "pom": "sha256-JsqO1vgsnS7XzTIpgQW7ZcD52JnbYXV6CXQVhvqTpjk="
+  },
+  "com/fasterxml#oss-parent/75": {
+   "pom": "sha256-/LvxwYyQR+aRfThPIGTiG0Klj8hfsFI6ni4BXv98YZ0="
+  },
+  "com/fasterxml/jackson#jackson-base/2.20.1": {
+   "pom": "sha256-C3SKsMx/KH21tgGMYUz+Z+fh9NgJQc4vQdMXzMO1tcU="
+  },
+  "com/fasterxml/jackson#jackson-base/2.21.2": {
+   "pom": "sha256-OMeJjHY7iZH/+9dpRZly4Bdr8MUFxzlRjHD3xX0W7tc="
   },
-  "com/fasterxml/jackson#jackson-base/2.19.2": {
-   "pom": "sha256-/779Z5U5lKd12QJsscFvkrqB0cHBMX7oorma4AnSYUM="
+  "com/fasterxml/jackson#jackson-base/2.21.3": {
+   "pom": "sha256-xELoDDE7VTLbLqfc0g4KAw+odvJACDRqS44Qof0uP/g="
+  },
+  "com/fasterxml/jackson#jackson-base/2.21.4": {
+   "pom": "sha256-kenJXgztc1a/puKCl/LB4qza5nMGcT+pRapSRcDQ/vU="
   },
   "com/fasterxml/jackson#jackson-bom/2.16.1": {
    "pom": "sha256-adi/myp9QsnPHXCtgr5C9qxv14iRim4ddXkuzcwRegs="
   },
-  "com/fasterxml/jackson#jackson-bom/2.19.0": {
-   "pom": "sha256-sR/LPvM6wH5oDObYXxfELWoz2waG+6z68OQ0j8Y5cbI="
+  "com/fasterxml/jackson#jackson-bom/2.18.6": {
+   "pom": "sha256-fbs7lCF81wHcG++7BXJKJ2+RdyHaVy6n6fPnmFcnyKs="
+  },
+  "com/fasterxml/jackson#jackson-bom/2.20.1": {
+   "pom": "sha256-DGRn7UyMc5JSTOcDymzj7YhZbuw5DxOwwmTy+WEwilQ="
+  },
+  "com/fasterxml/jackson#jackson-bom/2.21.2": {
+   "pom": "sha256-vGxUnmMpJ7udigraIMhGe1AH07eXx/XbA6m2DR3lm+M="
+  },
+  "com/fasterxml/jackson#jackson-bom/2.21.3": {
+   "pom": "sha256-BccqDyCuH9ec7X7SnP9y2yhC0WCXCn6gM06bX9BH1Zc="
   },
-  "com/fasterxml/jackson#jackson-bom/2.19.2": {
-   "pom": "sha256-IgBr5w/QGAmemcbCesCYIyDzoPPCzgU8VXA1eaXuowM="
+  "com/fasterxml/jackson#jackson-bom/2.21.4": {
+   "pom": "sha256-UqUOaWhqvUSJyWLbTBXzDuXMdzKEneYwGEXkZg2xoLc="
   },
   "com/fasterxml/jackson#jackson-parent/2.16": {
    "pom": "sha256-i/YUKBIUiiq/aFCycvCvTD2P8RIe1gTEAvPzjJ5lRqs="
   },
-  "com/fasterxml/jackson#jackson-parent/2.19": {
-   "pom": "sha256-bNk0tNFdfz7hONl7I8y4Biqd5CJX7YelVs7k1NvvWxo="
+  "com/fasterxml/jackson#jackson-parent/2.18.4": {
+   "pom": "sha256-kW6bv0P8CZQpLz/eLThXZL0hBgxg3/6caVwJGXgIfQA="
+  },
+  "com/fasterxml/jackson#jackson-parent/2.20": {
+   "pom": "sha256-tDt/XGLoaxZPrnCuF9aRHF22B5mvAQVzYK/aguSEW+U="
+  },
+  "com/fasterxml/jackson#jackson-parent/2.21": {
+   "pom": "sha256-OFHfYn+utGiHuVYQRjC3Sou7X33iLpdM8VmC4g4Dc94="
+  },
+  "com/fasterxml/jackson/core#jackson-annotations/2.21": {
+   "jar": "sha256-U8oIX0oVD3A/SeGqvZNb0DtD4eo9VdE1Q4KSryLO9Ws=",
+   "module": "sha256-yuj/7OwzKLbsuxOOJ0IY8v4cdymg6CTaVZJogQCVrUQ=",
+   "pom": "sha256-ccrFOSFR4qUozJoJF58KM0F58FxS+OWWz1jd8Suyfys="
+  },
+  "com/fasterxml/jackson/core#jackson-core/2.21.2": {
+   "module": "sha256-mO7k69IcgrUmtDiIjgOta245Zvxucizk433UWQ0+Sic=",
+   "pom": "sha256-urDlWZZJzLWrIanPnS5XGS3h5I5tI1JNwlPWL8c8ljQ="
+  },
+  "com/fasterxml/jackson/core#jackson-core/2.21.3": {
+   "module": "sha256-Oo16qn2FkIvxkaH2sqngDg77Viok2JShyrjnpFzfxs8=",
+   "pom": "sha256-t7i+9Rpmfc4nBvbq5X4megm/FgUHRjJVsKhUgFcjBHI="
+  },
+  "com/fasterxml/jackson/core#jackson-core/2.21.4": {
+   "jar": "sha256-S0CgY5byOfjeLaV0Ga3ebpTl7cGKIXHUceoF7u1OXC0=",
+   "module": "sha256-fH/dUsdwqHfiBgIa6WW0zisbK8I2YX+AhGe51lNWcrc=",
+   "pom": "sha256-50rI70rp1eUEq3+9pfYaOWRbej5mIkbV0JCpwLIuf98="
+  },
+  "com/fasterxml/jackson/core#jackson-databind/2.21.2": {
+   "module": "sha256-qODdfyv9PgmoyLc0nGEFb96cuGL4ZOvG8jGT5fYIXzg=",
+   "pom": "sha256-z44OzcNfAtoG4n9BV2ALqddknFJy5Na3le8qQvBwomI="
+  },
+  "com/fasterxml/jackson/core#jackson-databind/2.21.3": {
+   "module": "sha256-aeyjtvp+FA2CxKsy1DYbTHPdqyeN4u4R1NOO/fWdrH0=",
+   "pom": "sha256-GtcwZNlrjQKDccdJnGgHymjAh+1usDl2Y1qJTPMwEK4="
+  },
+  "com/fasterxml/jackson/core#jackson-databind/2.21.4": {
+   "jar": "sha256-OIjp5pq2b7rKrMmuoOn/vxU2gojkrKRosCTboRwJ+/k=",
+   "module": "sha256-mDoxWn3cUzCa6BhejCP9IbB54COq3vIoB6trA0tP6EE=",
+   "pom": "sha256-WMnIfD1G7I+1fYVfxnUYXgEUfzqaQVqSouRkpcArnOw="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-cbor/2.20.1": {
+   "module": "sha256-XjfYTrQdrSlT5zZ81FNtjswjeRDh8m6pZFXdPk/HGsw=",
+   "pom": "sha256-X8CHmFcUwMuk3mJD3H39na+AFryP4UJIb3Qtw+hiOUU="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-cbor/2.21.2": {
+   "module": "sha256-ozA7lZsbpX6Xu/kc0k8pB+FyJlGvFXB6Lz5KFxnqWIs=",
+   "pom": "sha256-ySiGOM7dC9qG6uJ+9D0TWFqKQMQATV9SCx/+//S54UU="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-cbor/2.21.3": {
+   "module": "sha256-TXsAjVX26N9oeLb4dt0SZMbA/e1fggVgqIKfhfFZVtg=",
+   "pom": "sha256-tmpGpWkGMKEcsr/5Hz555igtyCBxH62XOt7ckkWjz1U="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-cbor/2.21.4": {
+   "jar": "sha256-+96eJ2JbW4r1T70uGEEStUcc9DIWw4wrngOSBaUL1qk=",
+   "module": "sha256-A5R72Xjkpm0ymvvqhfTdqJh6gNn/5eH5rcbHbBz3ruU=",
+   "pom": "sha256-Lux81eQeUa/umLUa0SiUESf02uJSaiJJ7KZevdyqW14="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.21.2": {
+   "module": "sha256-Nbv6GN5I02+t9tOAcCICiJ27gVOEFFHTiTs/tZhUkCQ=",
+   "pom": "sha256-sUrUxGmsJiW4G4TTD/2hSKF0QiUI+DfHIbgIDfqfkYI="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.21.3": {
+   "module": "sha256-iUSrl2d5GT8DTx2dtPn5LIZwNi0MXxWt2LISyjyo+O8=",
+   "pom": "sha256-eZY6haU8mlEkwY1Sgf2ctdX58bCy9RBgjQNRMd0PlxI="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.21.4": {
+   "jar": "sha256-BV60wAirEvDLY+k6ZFRGPQMv3g/KhZQ9afjcdGlInks=",
+   "module": "sha256-lVROoBRJzehhPTyosMH+ia+adj9Yv+acOmEM2VXZr8w=",
+   "pom": "sha256-X4PC5uFqsLHsgGGkXsx/Uusq+0FEbxbTvG363xgl0e8="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-binary/2.20.1": {
+   "pom": "sha256-z/mfy9mLUIfKLExg7uqwdnKXmkm8AiDAwowRVqHzJj4="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-binary/2.21.2": {
+   "pom": "sha256-L7RDvIodHK0qXwJt8yz32s3VelVaVC/C5D8PMzC62G0="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-binary/2.21.3": {
+   "pom": "sha256-XptYyp2AekU7Z7fpj4zPzKaVGYw9kvQ/MXgHhIGZxzg="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-binary/2.21.4": {
+   "pom": "sha256-LeC9nA2QF2kSGnFILBzVcTmZxrJucMoNQqZHEZpxy0Y="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.21.2": {
+   "pom": "sha256-Z6nrQDTygtv09Ht5iBKUG+OJxgFLCdz02MJMp42fPpU="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.21.3": {
+   "pom": "sha256-bId1hw6F9TuY3rEKK5okXu4DCJKdww+BPDkshiikPNE="
+  },
+  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.21.4": {
+   "pom": "sha256-arVMqPPI5kc2b8Z/LBT58LDorFC2Bl2EVvmzv/G6VmI="
+  },
+  "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.21.2": {
+   "module": "sha256-MkCHqNbUxkhBqe1R7t3lhw8xQnR2wG1QGxTWcRjSZb4=",
+   "pom": "sha256-kS6F4iGHClCQbJcISkQrJTwJfpbZ8y/Xwk7/XOyAxCs="
+  },
+  "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.21.3": {
+   "module": "sha256-Qn05SK7b1Dwdg1x1Gqw9KZFOzNtsWFKPR1m30OjA/wY=",
+   "pom": "sha256-xn1LMpV2XYPKKTGF53J6lXvjbC5lG8DhM11MoDwsBHc="
+  },
+  "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.21.4": {
+   "jar": "sha256-Ld5KjxqtMwbAQPVv9A2oHG1Y3O80NMAIScm84J9WoHQ=",
+   "module": "sha256-5LfVU+0m8drP1tKXcReZ+aMAT7jx2qmgpS+PoM2OpzA=",
+   "pom": "sha256-88Q2fi4XuX1JJg7bcwsAzFVnsGb3IYyddUX0UFMNCrY="
+  },
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.2": {
+   "module": "sha256-OWVxUJp9tlv6x3emWatjRdujgYbax/yrWuizVVOYy94=",
+   "pom": "sha256-0Fd4iCjfgV6Y4BjJsAQBoR4boyctNNmEdqc2rG2X734="
   },
-  "com/fasterxml/jackson#jackson-parent/2.19.3": {
-   "pom": "sha256-I9GGyNjNBgFdAixxDHFUI9Zg1J4pc7FYcLApzCYBhoI="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.3": {
+   "module": "sha256-AS7ZMnc2hYZ5zF0CfZzLAllMrk+IIDlZVpQRAMB+90E=",
+   "pom": "sha256-H5+/Zh3jVzf73531DLfhrJelt4sVCfvON47oUjtxI2Q="
   },
-  "com/fasterxml/jackson/core#jackson-annotations/2.19.2": {
-   "jar": "sha256-5RZ0OjFtz4PFcv/Jy26MXowTSIDIxRVbAvezTpxdw88=",
-   "module": "sha256-MZtf0wd2wFk8yNxajX4ITkuQcJpDUGQYQqu9WfyByBU=",
-   "pom": "sha256-SVAWGuCtZsaze8Ku0S0hxleeF3ltv86Yixm40MIjpck="
+  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.21.4": {
+   "jar": "sha256-0axLmLcDBOVkSEI1if3l53WxAIiWQ60erWLMeBFjNoQ=",
+   "module": "sha256-QR9qF8XKEUt2LKE5Ernyj7p/Xhb026PrIWtDemHTDzA=",
+   "pom": "sha256-KsSN7+NQGgd6HZ3FUV3cOaZ5HKD1u0OYO6gUUkiBwow="
   },
-  "com/fasterxml/jackson/core#jackson-core/2.19.2": {
-   "jar": "sha256-qnfq8pKTqGjEc3IZT3xSh9d9k3CwTqJdP//B5JBLWIA=",
-   "module": "sha256-Ua8uZ3g6XXJETeajB8jj7ZMAklbNJ+ghkVVZohZcCUI=",
-   "pom": "sha256-gfatIwlG88U9gYwZ/l7hEcH6MxuRXEvajQGC5rT/1lA="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-base/2.21.2": {
+   "module": "sha256-BGxgsJ4FqRA4+jmFIN0veYsA5DVh7UUpvdUOch7FMn0=",
+   "pom": "sha256-L3fYF+Hc7PjAJMODBGNIpfrLyin+Ge20Ix54I9832rA="
   },
-  "com/fasterxml/jackson/core#jackson-databind/2.19.2": {
-   "jar": "sha256-ChvU6bDWcOYy1A7oxiWtN2IzUC8DwvWIm66pXQJbR6c=",
-   "module": "sha256-xgFVg0SRj0CDS7bVg4EepsiDvwaigXmkx04voYswbGg=",
-   "pom": "sha256-2KebdQK2m/JQaEwZCpiCOJImaG1dlikGdW2BzVskO4I="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-base/2.21.3": {
+   "module": "sha256-WWnEUAWDsEwokuNwlxLXmTJFpe/ux8T2py9JQ2CXDy8=",
+   "pom": "sha256-Vw5JrBLp5QhRXDNnOpXyQsptXxThurlRdhC4Td6Owes="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-cbor/2.19.0": {
-   "module": "sha256-qLWWRYzQPkdOAwOUJpAQeKzOtwMSau5jaUo0HpbWXoo=",
-   "pom": "sha256-p8eH3uN+tGj3MxtELbwPFUDxQnRveVmBu7YkgRY56K8="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-base/2.21.4": {
+   "jar": "sha256-zmKCejOB7y23ElA+JCq1pRqIFhOpRGlIo8JbLX3zJv4=",
+   "module": "sha256-yzROcQJIyhS7pGHcXHS/MK3z+0cDympGZzBzZJo20U4=",
+   "pom": "sha256-WZsoheBGikl+Y14F+0teJsJyRlq92h05A7E+aqLUrWY="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-cbor/2.19.2": {
-   "jar": "sha256-RQ268UVD98LoE4cKousG/Nu3kxbYCzDMT32oMfNYLPM=",
-   "module": "sha256-tEgT9KJg3WOlW7Xcc9OsavHi+RwzrD8FfebYE6EiXeA=",
-   "pom": "sha256-o4vv9jT/C41ZaXIiP2tD7UtWatoxSBB5rwj9Hxn/mLs="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-providers/2.21.2": {
+   "pom": "sha256-WdSJdOfjAht1Phc3LKLrbUbNpDsqBuQ9NhhO0qgAtgc="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformat-yaml/2.19.2": {
-   "jar": "sha256-gKIT59mYJEkiq3vPCTjqA+t4aOiOLQWoQHxiKMiFo34=",
-   "module": "sha256-bpyu0tDwqryZNnVPNzN+Dxc2MdahWxjE2QRpVtZ1U24=",
-   "pom": "sha256-1UeZ1Ba/pn91wvGU3IgKE1dPvVXmQCqH45NImPebgM4="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-providers/2.21.3": {
+   "pom": "sha256-mufc5E5czVghK++JSYqycVCNv+ibL5CVvMYuMF47M4U="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-binary/2.19.0": {
-   "pom": "sha256-D8yK4bXILDgeQPw9uULCgMHMSECz5sDekmOu9v4D0Zg="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-providers/2.21.4": {
+   "pom": "sha256-XOZdeRVipIWsPsuw4RXTiOer6cE1CLTjFS9R4oqhN/4="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-binary/2.19.2": {
-   "pom": "sha256-z8A2j768TpMUNzf2pDHWjpLPPDXMlFmLo1U+1wYYEQk="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-yaml-provider/2.21.2": {
+   "module": "sha256-RrAcs3ZS45Lj9hvL/FGLNInrcneE5aiFJLWXHgZM9rw=",
+   "pom": "sha256-Lm/igSPFGgQZfnWIOnhoIMFhMPE110fnnstPg6X/z60="
   },
-  "com/fasterxml/jackson/dataformat#jackson-dataformats-text/2.19.2": {
-   "pom": "sha256-F5LLcfGWGg/nXi21/CckZovisBQX8LzHOee1AOIoFAE="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-yaml-provider/2.21.3": {
+   "module": "sha256-L7Ygh1g3EYF3YjOF5I/stOhD1RSGcpacgl/f9UF+eho=",
+   "pom": "sha256-Z9qUPcXehjOFDms/xyHMKH2rl76EGU6QtAk4qF13Ej0="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jdk8/2.19.2": {
-   "jar": "sha256-YFX+8QdW6L0bDogHqh2IEzjGPKldWSceHaSSK5oXWB4=",
-   "module": "sha256-cJMXXvltnjxoFL59n5uQeZzGsd/JDqi8ZUVP9byleEo=",
-   "pom": "sha256-u2kaYgtZPgNo7zrOifnc1dY3VtXlvAXdyay3ih/Ny+c="
+  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-yaml-provider/2.21.4": {
+   "jar": "sha256-roVOKq6BimCVzFMfl7cBYivKHVRQk45Pe7jRM8sJvIY=",
+   "module": "sha256-wvsstICxrpnT+Osdpn016EMLCSsprOLdMtEJK0F21ng=",
+   "pom": "sha256-D3YLbLKPtRH0KFsez/uMOHINHfGxWG6YoFQ5GjbNcGM="
   },
-  "com/fasterxml/jackson/datatype#jackson-datatype-jsr310/2.19.2": {
-   "jar": "sha256-lwn0Pg+lYlYz7mbbbAePsejHygIJJpa6lep4Xb8PpqE=",
-   "module": "sha256-HNFClAh9xmpIvf8+t1CZyHsK0paspR6AgMuc3yCRF6E=",
-   "pom": "sha256-sa5Nojzw/imhXWUC4XcpfAssYp3Nlpy2RFfVVLZacS8="
+  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.21.2": {
+   "module": "sha256-B06Ws55CQYkY7RjO9MoiAbdMP5+/VGw7anBHdEH7WPw=",
+   "pom": "sha256-wjV/yWS4hZBOqICjyiVpKrrhWLxbPOIcvr6mTI0k5DI="
   },
-  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-base/2.19.2": {
-   "jar": "sha256-F/5iz/a/euqvdBNgCa9cS0mVSIxTe7bpKPcO2s7I4LA=",
-   "module": "sha256-1+OmfyY5twuE4/7bwZqTZKfMClnh7rl5lihDoARyjKg=",
-   "pom": "sha256-cuutsSEGvT1wp4JQT6g1ZL/R7oZHn5ZWPYMrnWt96rs="
+  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.21.3": {
+   "module": "sha256-tYdKwhjIspBZLzCb0T3LRvNvOLmvUSvvPi2p+/7ZU3w=",
+   "pom": "sha256-eL7XEr4qyxhl2U/MhX69W6hG9XsEn5OhYdFqQJ4fIck="
   },
-  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-providers/2.19.2": {
-   "pom": "sha256-B2S/Gps0yugUzz8hO2oCKSBV4P0dxXOuixNfE/xre2M="
+  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.21.4": {
+   "jar": "sha256-1cV5j/+nYLpqhKfJtlyvV3+SuNHGvMtx116T4s5Zvx0=",
+   "module": "sha256-E8DadXLb3NYJ2t6yg3r8jvOGfM3k4Dl344b0kBH4ApU=",
+   "pom": "sha256-jGiy0wbj09o1vZEjtigcUR2zNvXGQq8+qzvphkcDfDM="
   },
-  "com/fasterxml/jackson/jakarta/rs#jackson-jakarta-rs-yaml-provider/2.19.2": {
-   "jar": "sha256-zWNZeK73fG8NxbLTOhKhOo8HDmOjSVt9bCxrJRIwoSA=",
-   "module": "sha256-LLWfJRGJTBuWIQyhhK8LGvrXD+4HLMIfSo2OmEQe9wo=",
-   "pom": "sha256-JEYduYSE7ns8yTkLEKZyXfXp8JfN0XXnlwdnHCAmRcU="
+  "com/fasterxml/jackson/module#jackson-modules-base/2.21.2": {
+   "pom": "sha256-qVLG+eo23+odRjGC1fBqdFLbZ1Hcso/BrdN0ir/6WN4="
   },
-  "com/fasterxml/jackson/module#jackson-module-jakarta-xmlbind-annotations/2.19.2": {
-   "jar": "sha256-u69EflB7FOb/s/dVxLHmD1I5nHPzM4BfNK+6Z+8XWSs=",
-   "module": "sha256-HhkceCnIbeQvm7s6uph3Gdgcs49aDZdx5nQFHka3EDI=",
-   "pom": "sha256-mRKux2ADWIe3cb5/imHAWPOSt6WClRANzzqay8nAKec="
+  "com/fasterxml/jackson/module#jackson-modules-base/2.21.3": {
+   "pom": "sha256-4sV2jKA0u772fM7hEExC9zjaKSpvhRmOY2FCvyk67lA="
   },
-  "com/fasterxml/jackson/module#jackson-modules-base/2.19.2": {
-   "pom": "sha256-V6S5QhVKz4VVeikvO4O3cnMAfjxwJak5UDScL9GoYVo="
+  "com/fasterxml/jackson/module#jackson-modules-base/2.21.4": {
+   "pom": "sha256-DiaW6w9tkdIZS+Ohm+rDXeBIVDukxMCfCG6fJyVhtl0="
   },
-  "com/fasterxml/jackson/module#jackson-modules-java8/2.19.2": {
-   "pom": "sha256-o8wywUW5Yr45UE+FNsrGISTry1rVAy2TC8ck/flOgqQ="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.2": {
+   "pom": "sha256-T0KMISebw0vUTVHCeWdB53r9f523/0qTGkPHsBocRZU="
   },
-  "com/github/ben-manes/caffeine#caffeine/3.1.8": {
-   "jar": "sha256-fdFfnfG+I4/6o2fOb1VnN6iAMd5ClNrRju9XxHTd8dM=",
-   "module": "sha256-SazUz4G+Hk6GgFTw00/PXHdWCEWVBzB86HjNuk/dTYQ=",
-   "pom": "sha256-Rj9PiWOKroLGVLPyhC6NA/eg1IGUxCYEbdnJXOBjJu4="
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.3": {
+   "pom": "sha256-bruYglK4vRR+eaxUanoPWti0as+LfvJykzbwCVYs+NY="
+  },
+  "com/fasterxml/jackson/module#jackson-modules-java8/2.21.4": {
+   "pom": "sha256-n/EdPH2m13P2DTrddB5fTvK4tnVg1/cppYhamWCXU/s="
+  },
+  "com/github/ben-manes/caffeine#caffeine/3.2.3": {
+   "jar": "sha256-ynDJCl0c4VEYgM6ck9StIhCPYREdPa+R61J2K1cb0Xk=",
+   "module": "sha256-jZo7mA6b1wQS7jObJFYxNhezuK4uhon5s8vwZAzVjzw=",
+   "pom": "sha256-n3BPkIN5e099DB1chV00zSaNVEzwa0KD1c5CiKz8nuA="
   },
   "com/github/jai-imageio#jai-imageio-core/1.4.0": {
    "jar": "sha256-itPGjp7/+xCsh/+LxYmt9ksEpynFGUwHnv0GQ2B/1yo=",
@@ -132,27 +251,27 @@
    "jar": "sha256-7px1HwaxEukrN/deT3OhfQPvLDMCxujZhq28xyG2PLA=",
    "pom": "sha256-buHqFliOzsn79BLXrRulV7xFbOCXUg3uXkzQiuYcJ4Q="
   },
-  "com/google/code/gson#gson-parent/2.11.0": {
-   "pom": "sha256-issfO3Km8CaRasBzW62aqwKT1Sftt7NlMn3vE6k2e3o="
+  "com/google/code/gson#gson-parent/2.12.1": {
+   "pom": "sha256-yeewt+Mb574iaEl5wGgAHGUssRPE5u2JTjm2Q97gf8E="
   },
-  "com/google/code/gson#gson/2.11.0": {
-   "jar": "sha256-V5KNblpu3rKr03cKj5W6RNzkXzsjt6ncKzCcWBVSp4s=",
-   "pom": "sha256-wOVHvqmYiI5uJcWIapDnYicryItSdTQ90sBd7Wyi42A="
+  "com/google/code/gson#gson/2.12.1": {
+   "jar": "sha256-6+4T1ft0d81/HMAQ4MNW34yoBwlxUkjal/eeNcy0++w=",
+   "pom": "sha256-C1c17IX0UoLx4sdpd5gAQnsVCoFj9AUJOpKAtxyrGXg="
   },
-  "com/google/errorprone#error_prone_annotations/2.30.0": {
-   "jar": "sha256-FE86771uJ9rsVdN1OyxrE8Gv2vDPBIFs21ZFiO2S8b0=",
-   "pom": "sha256-9xOEnCOzSVPoVFZdzoqnlcrgwUFmEbcgwhRhMix5X4Y="
+  "com/google/errorprone#error_prone_annotations/2.45.0": {
+   "jar": "sha256-a6YVEOIpROiuw/6XCXLQiNjaEyok8ryBekPHtwZlzCs=",
+   "pom": "sha256-lb5z+ah4dsla7xDcxUk44fHEWihQwxbDP73s1ZD1EoA="
   },
-  "com/google/errorprone#error_prone_parent/2.30.0": {
-   "pom": "sha256-Xog0zMDl7Qxy8wbCULUY5q0Q0HWpt7kQz2lcuh7gKi0="
+  "com/google/errorprone#error_prone_parent/2.45.0": {
+   "pom": "sha256-zgCLlZZS2RDuVHgcvGxsU8Bj0qoIOjAHj0pD/JdFZmg="
   },
   "com/google/guava#failureaccess/1.0.1": {
    "jar": "sha256-oXHuTHNN0tqDfksWvp30Zhr6typBra8x64Tf2vk2yiY=",
    "pom": "sha256-6WBCznj+y6DaK+lkUilHyHtAopG1/TzWcqQ0kkEDxLk="
   },
-  "com/google/guava#failureaccess/1.0.2": {
-   "jar": "sha256-io+Bz5s1nj9t+mkaHndphcBh7y8iPJssgHU+G0WOgGQ=",
-   "pom": "sha256-GevG9L207bs9B7bumU+Ea1TvKVWCqbVjRxn/qfMdA7I="
+  "com/google/guava#failureaccess/1.0.3": {
+   "jar": "sha256-y/w5BrGbj1XdfP1t/gqkUy6DQlDX8IC9jSEaPiRrWcs=",
+   "pom": "sha256-xUvv839tQtQ+FHItVKUiya1R75f8W3knfmKj6/iC87s="
   },
   "com/google/guava#guava-parent/26.0-android": {
    "pom": "sha256-+GmKtGypls6InBr8jKTyXrisawNNyJjUWDdCNgAWzAQ="
@@ -163,8 +282,11 @@
   "com/google/guava#guava-parent/32.1.3-android": {
    "pom": "sha256-QfwmRk+6irC1W0AmdrRTaeCqqbqOClpd7IBFKQisl+E="
   },
-  "com/google/guava#guava-parent/33.3.1-android": {
-   "pom": "sha256-bhGYbqclC1H4RxV+Lck38yowaATfzgAHpegd25uVxXk="
+  "com/google/guava#guava-parent/33.4.0-android": {
+   "pom": "sha256-ciDt5hAmWW+8cg7kuTJG+i0U8ygFhTK1nvBT3jl8fYM="
+  },
+  "com/google/guava#guava-parent/33.5.0-android": {
+   "pom": "sha256-vXfMLa2RkS8aO/+nv35Xbs9XmS9Y+a+hMv1h7yULqt8="
   },
   "com/google/guava#guava/32.1.2-jre": {
    "module": "sha256-5Azwhc7QWrGPnJTnx7wZfhzbaVvJOa/DRKskwUFNbH4=",
@@ -177,12 +299,12 @@
   "com/google/guava#guava/32.1.3-jre": {
    "jar": "sha256-bU4rWhGKq2Lm5eKdGFoCJO7YLIXECsPTPPBKJww7N0Q="
   },
-  "com/google/guava#guava/33.3.1-android": {
-   "module": "sha256-aXFhTd7uAD5U0racawyUzopbXrqYDRZFXIHfkImnrLc=",
-   "pom": "sha256-xyjbbycFyj6mo88s8SYNvv86RSQkmhsbkA7c/p1yFC8="
+  "com/google/guava#guava/33.5.0-android": {
+   "module": "sha256-VBlBS+YhDjiUXoYbX2HoLM9pCnlUh32w6Qg7ynO1wNI=",
+   "pom": "sha256-fT1kSzi6wDHGFcPoun4A3CE1u63BHqWaSNvO3EIqYqA="
   },
-  "com/google/guava#guava/33.3.1-jre": {
-   "jar": "sha256-S/Dixa+ORSXJbo/eF6T3MH+X+EePEcTI41oOMpiuTpA="
+  "com/google/guava#guava/33.5.0-jre": {
+   "jar": "sha256-HjAfDFKsJIsLFP3D0SKDx3JS1Nb0hSHVcufYxMLMSsc="
   },
   "com/google/guava#listenablefuture/9999.0-empty-to-avoid-conflict-with-guava": {
    "jar": "sha256-s3KgN9QjCqV/vv/e8w/WEj+cDC24XQrO0AyRuXTzP5k=",
@@ -192,9 +314,9 @@
    "jar": "sha256-8CqV+hpele2z7YWf0Pt99wnRIaNSkO/4t03OKrf01u0=",
    "pom": "sha256-N/h3mLGDhRE8kYv6nhJ2/lBzXvj6hJtYAMUZ1U2/Efg="
   },
-  "com/google/j2objc#j2objc-annotations/3.0.0": {
-   "jar": "sha256-iCQVc0Z93KRP/U10qgTCu/0Rv3wX4MNCyUyd56cKfGQ=",
-   "pom": "sha256-I7PQOeForYndEUaY5t1744P0osV3uId9gsc6ZRXnShc="
+  "com/google/j2objc#j2objc-annotations/3.1": {
+   "jar": "sha256-hNOhUFGEhfgUDqmbiphWVnSWKfZDPJK4DHWzaro7CZs=",
+   "pom": "sha256-FFcIOFAANPwbR8ggXOHJ1rJVwczdLRr9zcv3XomySjM="
   },
   "com/google/protobuf#protobuf-bom/3.25.1": {
    "pom": "sha256-Q3hpcMGst8EZyWH1PqhWpLwL9r8M7/qwrSqE8mLPFlQ="
@@ -239,10 +361,10 @@
    "jar": "sha256-ueJLfdbgdJVWLqllMb4xMMltuk144d/Yitu96/QzKHE=",
    "pom": "sha256-igaFktsI5oUyBP8LYlowFDjjw26l8a5lur/tIIUCeBo="
   },
-  "com/webauthn4j#webauthn4j-core/0.29.3.RELEASE": {
-   "jar": "sha256-KwcixSJzMd6gy6hVyM06C0wu+d1SKN3HP7g9wV4ado4=",
-   "module": "sha256-LvUJKU66sFQfwNJLBbuUReNtMbveczzXFFsUtKujeYg=",
-   "pom": "sha256-mRqiEmv00c88ly/MiIKgb0F2Q17FlC1CT2+Ou6GGp2A="
+  "com/webauthn4j#webauthn4j-core/0.30.3.RELEASE": {
+   "jar": "sha256-ImMLOm2Nc0g0YefrEM7zBvAa6bj0Ngv3dlLbTzxUPpk=",
+   "module": "sha256-Fk3v8JvA8Xmj81UDsRZYe5D4iy/UziJ/qokmOHWdlX4=",
+   "pom": "sha256-O7ei1PlZN4l4bQ5Bj/IaYoWQ6AijKWxVDIwcbS+OHPY="
   },
   "commons-codec#commons-codec/1.11": {
    "jar": "sha256-5ZnVMY6Xqkj0ITaikn5t+k6Igd/w5sjjEJ3bv/Ude30=",
@@ -251,17 +373,17 @@
   "io/grpc#grpc-api/1.65.0": {
    "pom": "sha256-JD7d8N/78ktOlxt4m6NO0zUb0X85Y3k8JaiNJv98dDk="
   },
-  "io/grpc#grpc-api/1.69.1": {
-   "jar": "sha256-qNPW3McfOrYT1miEIoK0iL3ZPT6ZoO9dyn7ub6c0woM=",
-   "pom": "sha256-vq8uR11cRdBjTU0yS/hNsqjWqSkilx5vfcJ+hRxCkH8="
+  "io/grpc#grpc-api/1.79.0": {
+   "jar": "sha256-8JQQOA3bZs/lKlyGViS+ivdQQz8LVQ79+rPf+d8rl6w=",
+   "pom": "sha256-JmseSdnkOVkZg3LjCMOdRswl+n215fJ9eMyAu1Vw6rw="
   },
-  "io/grpc#grpc-context/1.69.1": {
-   "jar": "sha256-Re+VuMFYqLW906y2e55oLvJUFLsUj0iOyEdDirZHFdQ=",
-   "pom": "sha256-beKbzqslob0L4R7qhGjQ4/HAxHbQpTMhW0/eHIKEtXA="
+  "io/grpc#grpc-context/1.79.0": {
+   "jar": "sha256-2RHrQSkNPW3X/1Ibd+gLRV1YRZ6Tn+jb8hxHldlRZVw=",
+   "pom": "sha256-i8Sa401Id+l14hmOgW1J7mlbywzBgIfr/XTaqgy7uG4="
   },
-  "io/grpc#grpc-core/1.69.1": {
-   "jar": "sha256-UTUsra7L+aSkqkLZP28fxyjx/QGwUWgDg+0J5WMf+9A=",
-   "pom": "sha256-loCY9KhFG7zT17iMaoq1t6dO+A397npgUvNS//eDssU="
+  "io/grpc#grpc-core/1.79.0": {
+   "jar": "sha256-OQXcx9ViiPpLEC8K+U+UHDkxZ+xfzh/CqWYvKpxTghs=",
+   "pom": "sha256-nfaay6gScxZozShau6ptg457JS+kZdAk+1X6EZEF60U="
   },
   "io/grpc#grpc-netty/1.65.0": {
    "jar": "sha256-zukwf1gJhY/XtLwR1Sxqz/jamJ3yiCItDGir7Qm6SI0=",
@@ -283,365 +405,357 @@
    "jar": "sha256-aVtu9QQdECm9RyQHyMvdI11S+zJ0DZq8l64GDKggRxo=",
    "pom": "sha256-iBzI5CKWjAreK+XJmBLu/82qMein8Sf9cquJgQgpgGE="
   },
-  "io/netty#netty-bom/4.1.121.Final": {
-   "pom": "sha256-E24RjGngF0Wbor28weVaD9w2dD1X8oqOoWKpjR/LtjM="
+  "io/netty#netty-bom/4.1.130.Final": {
+   "pom": "sha256-dqNTovsxFLYpJzr1qWcHRxN2khV8ppCUw43CNxPXCn4="
+  },
+  "io/netty#netty-bom/4.1.132.Final": {
+   "pom": "sha256-F67eZps8S9Cd/XqOfvv86FFkmqQEW7D8QI1P/h4AdLM="
+  },
+  "io/netty#netty-bom/4.1.135.Final": {
+   "pom": "sha256-1agON0mmwfnG/tcHR/i8HdxUHdnFyT66Rz/s4sGVvfg="
   },
-  "io/netty#netty-bom/4.1.125.Final": {
-   "pom": "sha256-xKF8K1VcdW41xsJQz1dSjD0uyGAeReAOHEXTofHPAhY="
+  "io/netty#netty-buffer/4.1.135.Final": {
+   "jar": "sha256-KhlPmfyT0HxNRC0ErHG9LcVtMYjNDkJwzcKpU9GVa/k=",
+   "pom": "sha256-Po4IRLteQzMLL/EoMkLHHNMIDU+nW8cnWPYK6bBKiyA="
   },
-  "io/netty#netty-bom/4.1.128.Final": {
-   "pom": "sha256-6EgBU0x4auPRUcKkhzZyrehbCxxlKXM1Y8134bo5XIQ="
+  "io/netty#netty-codec-dns/4.1.135.Final": {
+   "jar": "sha256-XpltesdZfzaKsRT7uR0WeIkYx+W/FmNFxR5W21TVD9E=",
+   "pom": "sha256-1eqQayecwttORBHlQS3ziBeJCnImOQSvK0ienaH+VAw="
   },
-  "io/netty#netty-buffer/4.1.128.Final": {
-   "jar": "sha256-Jb77ayA7SS6tMqUOc3SiUFBKS4vMYru4lZLv3zP+Pp4=",
-   "pom": "sha256-kTgt1XW9T7AyzRhJTMh+BD4YIIM8NXOsMkcVD5aQgPc="
+  "io/netty#netty-codec-haproxy/4.1.135.Final": {
+   "jar": "sha256-uNg+XaA6IVrFtTTKmT2Lq2i2GQXewJhpdsvycia9Vy8=",
+   "pom": "sha256-JCN9fOQ93IOSjD2phAjugW0Rdyqx6CjsETk8ruQYQ0s="
   },
-  "io/netty#netty-codec-dns/4.1.128.Final": {
-   "jar": "sha256-u5qW8kV+IacKftui8LiOvF8GyohR9iFTzMacDp3I4gg=",
-   "pom": "sha256-WxwtwXjziq/oavyyerkx/QGdK272ox0Z0/DKKTrMayY="
-  },
-  "io/netty#netty-codec-haproxy/4.1.128.Final": {
-   "jar": "sha256-82SM6nywJ+8KfTCuXEzfVWCVTKfhVkwjvU0B4uZu4vw=",
-   "pom": "sha256-0S/Naoyzjg701bI69Q+QBz0PBI7cBPK4nRJGVn+3FEE="
-  },
-  "io/netty#netty-codec-http/4.1.128.Final": {
-   "jar": "sha256-dkxClm3MnfhUE+IOCn+X08toIhl3L7jcoybgovDl9fM=",
-   "pom": "sha256-IWZQVqRQE/BIOYpXmYA+1Zj4yBjUWsSABlIyG4hYzKc="
-  },
-  "io/netty#netty-codec-http2/4.1.128.Final": {
-   "jar": "sha256-Rnm13lVq5UWHM/hEZX2RLeIf25aXJLbL1bGUKqCUyeY=",
-   "pom": "sha256-/MSa+wuxBCjX6LOlvmUApo2Hfh9sj3syhGNTq5is2KU="
-  },
-  "io/netty#netty-codec-socks/4.1.128.Final": {
-   "jar": "sha256-gxboFZNUQSqv8A+Ozmjqwfd6GXB9H1nav1BFfLdS7Os=",
-   "pom": "sha256-WQy4n/NyKrKoPIa1M/NlEkRWvjKSg3whUEd3Sgb48nM="
-  },
-  "io/netty#netty-codec/4.1.128.Final": {
-   "jar": "sha256-0qrYGYggsdCFb6k/4KxvGTW9lQpIqyuF5bStvfxfp7Q=",
-   "pom": "sha256-Wjb0rUE+qslHS9wKtZBKZMfplniQDofNQPjqb/TVAWo="
-  },
-  "io/netty#netty-common/4.1.128.Final": {
-   "jar": "sha256-V12BA0KyQA+vgIW4/AveCUMtr26LknxNyyRvDuWz6Y8=",
-   "pom": "sha256-8VBjPV5LdwT/Wqdf4jXBXcqNwn+Sei32qMMGwmHhPTo="
-  },
-  "io/netty#netty-handler-proxy/4.1.128.Final": {
-   "jar": "sha256-gIQ08tqZP7DzJ2Y6qO8wdWx+6UsWQiE4jsY/7UqfaqY=",
-   "pom": "sha256-IxkMAx2zJZnCAzvie+9NrCzY2AgdUZ0H9+EjBQG3ic0="
-  },
-  "io/netty#netty-handler/4.1.128.Final": {
-   "jar": "sha256-2eP9m4OcsgcDD/04XVs8CH2/dGpkMFbbVE8WMYVzl18=",
-   "pom": "sha256-Us8llYniP11RyEQGwResnM9zVXf3ozmDomKHwiJzd0w="
-  },
-  "io/netty#netty-parent/4.1.128.Final": {
-   "pom": "sha256-MP+WtQDff6aHKn4uvjY57xc84HQ+FiUX+w50qiC77nQ="
-  },
-  "io/netty#netty-resolver-dns/4.1.128.Final": {
-   "jar": "sha256-JxwndI/K5eaL7nSvgaFQ0cQLTCE9g23LFYQ8CQpFLEo=",
-   "pom": "sha256-4Plrh2cPdoEbY9rr2Uv3hf4QbqykPe90SCWcmUYUzJE="
-  },
-  "io/netty#netty-resolver/4.1.128.Final": {
-   "jar": "sha256-OsK48KAP7HhaBkgXL7uLrGqOj1Tn1aqVh5Dl3nBQS2s=",
-   "pom": "sha256-Ksv4nHRODB31ls68vwy+qbr0JtFbFu81VXSpeMcxhBU="
-  },
-  "io/netty#netty-transport-native-unix-common/4.1.128.Final": {
-   "jar": "sha256-hWPiIpFJ2UKYjUp6DsfAG5oF3vUq0oRGM94lxcCmhp8=",
-   "pom": "sha256-DYZVX0OzfMzjiI4UgkIJYa0KrRxil44dUZifKr3S3xo="
-  },
-  "io/netty#netty-transport/4.1.128.Final": {
-   "jar": "sha256-3JEHqukxy1z1lHGDU1j2i0y5VIyfsKn+Bqzyo9PUIvI=",
-   "pom": "sha256-7hczPyV6AU9abJ92wHCjpfn4tL2ZxInU1ErEkMPFJek="
-  },
-  "io/opentelemetry#opentelemetry-api-incubator/1.44.1-alpha": {
-   "jar": "sha256-jb9FHOWA+gJS7pynczH9IXEHEMqbc1oTWSQerTvo6+U=",
-   "module": "sha256-4xVFUKMLo5DGJMsWRkRzAzGPseeQ2ocO2UGb1TcBvzQ=",
-   "pom": "sha256-hcOLlNH3DV4pzm2VhFaKae4m3X3nMZcCFsp0FHuxNlI="
-  },
-  "io/opentelemetry#opentelemetry-api/1.44.1": {
-   "jar": "sha256-CX4ucci4yBP0oTF2uq+7uxJLElP1yf/9EQvCrddKzpM=",
-   "module": "sha256-RbSspNj7Vc4bw+hkVvSTGQhRnvRJIb9+zLskhezCVeg=",
-   "pom": "sha256-KS4M34NNybob7DZvStv+UzZx9DZ3mlfBgshKTLU/PKQ="
-  },
-  "io/opentelemetry#opentelemetry-context/1.44.1": {
-   "jar": "sha256-AGs/fDiANWqG8CxA7t66Ek8iai8UX+kEzBt97wCIurA=",
-   "module": "sha256-h8s/2z9n8MpQ+C211ma7biS2jngCKKCXZD6JuXFQZGA=",
-   "pom": "sha256-zODnGGvOKSWMYdP68YUjTedaN3g81Lz++gr15YzkCWU="
-  },
-  "io/opentelemetry#opentelemetry-exporter-common/1.44.1": {
-   "jar": "sha256-JZtlrcHolpgEtCMlKb1Sy6qr+GBJxATyW841iYAjaWs=",
-   "module": "sha256-yW92+ff4JJk+mdYynDqOkJULe+ASlBrbPoo0jtK9gJo=",
-   "pom": "sha256-zBc+te2QVHVmGNUJFoMV9UiNn+doBox0QYX/3fBwFVI="
-  },
-  "io/opentelemetry#opentelemetry-exporter-otlp-common/1.44.1": {
-   "jar": "sha256-WJOFzt6Ol0oJJ1PXuvvFr9JujqrZcOl1+1EQZVe9rkE=",
-   "module": "sha256-K1ONCNGjdLY5Pj6Ucmzad+9FwSIDvt+g3HpEBSG5tRU=",
-   "pom": "sha256-/n6L61GdAJnLCzn8YmfP8rXdEgpSF92tJtJbvVI+IDg="
-  },
-  "io/opentelemetry#opentelemetry-exporter-otlp/1.44.1": {
-   "jar": "sha256-k4T6qDHwgt0QyksJ6xkG+izdiooP2/ylbrtPtNbiBew=",
-   "module": "sha256-aK04rzhflHG9FcXFzvj3ZWLTSO55JVXtaAMt9AGWP6I=",
-   "pom": "sha256-xEkzR+8x4M1O7083/BT7LDLOoOZ+kY+c5UZbuZtpKp4="
-  },
-  "io/opentelemetry#opentelemetry-sdk-common/1.44.1": {
-   "jar": "sha256-N3D8R37g+rIeeWu1WfCpltOMdE86Fwho0bO4W2O4J9A=",
-   "module": "sha256-GJDjyaKYoES0Wvc0EfKQ7GN7RLKHJReJ9jbHrWMmbic=",
-   "pom": "sha256-lSuXrrc9sdi6OocSdRPbY15F9Dy3jFqJY10DCmoyG/E="
-  },
-  "io/opentelemetry#opentelemetry-sdk-extension-autoconfigure-spi/1.44.1": {
-   "jar": "sha256-80eK+W5PL1/WAoNSJVPeTOmcA2BqFuRg0HvG7uEvn5U=",
-   "module": "sha256-RR2LypYXHnQYdi+k56TE+NaVsft0p9/2VcEvR1l0ACY=",
-   "pom": "sha256-0VY919SNjat3nNL+nHsvMUuDezLjJlT2yvvfvzQCCkw="
-  },
-  "io/opentelemetry#opentelemetry-sdk-extension-autoconfigure/1.44.1": {
-   "jar": "sha256-IsMSy/77GmqKsJc/P//oLDJpCJgmSqW6eUH77TM/Rrc=",
-   "module": "sha256-8Pp/J/HrRfuGKXzUhTVHWdCdSD4toO5+CM3+rJg8S50=",
-   "pom": "sha256-d8LvW3ZBR/ugGutAqaLHbH5BoVoWB31LRfYqywraQsM="
-  },
-  "io/opentelemetry#opentelemetry-sdk-logs/1.44.1": {
-   "jar": "sha256-ukqXlm3tKSfcqubpG/ChcHhn5EzD3Srkx++CFL342vc=",
-   "module": "sha256-WqzBloLcDuNB5WKaKCnrrdgQ2FlKOddardqk2bSD/Bc=",
-   "pom": "sha256-ZfhfVBB+2/csorRqovDFeVBl4sdD6nAi2WyWJm6PJb0="
-  },
-  "io/opentelemetry#opentelemetry-sdk-metrics/1.44.1": {
-   "jar": "sha256-PAlmipbx6UQ9KJSuRWZ0yMOLIhwJbDkfyBYW2qZyv2g=",
-   "module": "sha256-6rYDVYnMHynQbSW4JEa6175P6OqXdHjg35UhMe4e1Vo=",
-   "pom": "sha256-0aP1lEWdRQUX5k6D+dqjIj5RxSfouDGYLpfsDd7OjN8="
-  },
-  "io/opentelemetry#opentelemetry-sdk-trace/1.44.1": {
-   "jar": "sha256-/wE6uUVWfcy13eY496NmUZ3vvS0TjfE3CTboR+9gjIc=",
-   "module": "sha256-GbZ9F2m+2icA2wziDS5OMg+dGMHX3DW2iy2rq2e99M4=",
-   "pom": "sha256-Yhr6Z+8S2iKViUfNm8JR0vbCfSgzMOu+XKJv6fjscpo="
-  },
-  "io/opentelemetry#opentelemetry-sdk/1.44.1": {
-   "jar": "sha256-fGTzMOwZeh64gFm5fck3b9uYNmlQJ8lqDLTnTvkXzr4=",
-   "module": "sha256-l4xnOlg7C4VWdDijcn/JJ/uxB8zdniLEV27NQ1O8bto=",
-   "pom": "sha256-mSRNwYlhphYEI96Ks0Gg1cd5VcUrFHoFzLxxz75qrXU="
-  },
-  "io/opentelemetry/instrumentation#opentelemetry-instrumentation-annotations-support/2.10.0-alpha": {
-   "jar": "sha256-+M7F7I2nF9sluK0wctA0PmNvW1uHv/2T2wks+/2/SAI=",
-   "module": "sha256-SX5VTcazi7yAtwUGYkv4ZHL7gPsSRhBUX/wVCtyVQPM=",
-   "pom": "sha256-8NVbPyHN3//YXrGy4nd1BuIhLmQEB381sh/GlUJ+/4A="
-  },
-  "io/opentelemetry/instrumentation#opentelemetry-instrumentation-annotations/2.10.0": {
-   "jar": "sha256-kGuirHRxCeRUC9hyN2P8HQxRYAuf6iA7oidqQpWb9tM=",
-   "module": "sha256-W6mFKXlR/zMxayDtgRXkPLgnZc7N74ijq0y9i88sOuY=",
-   "pom": "sha256-6QM+fjTF3BegyTlR1hFKejiSr6JyVICuptsHYcgK4n0="
-  },
-  "io/opentelemetry/instrumentation#opentelemetry-instrumentation-api-incubator/2.10.0-alpha": {
-   "jar": "sha256-5q0LzuRnSZPxX9ZyACCQ97EI/+lf59otiCmJy+txmkw=",
-   "module": "sha256-4KjCBqOkKfT0rs73Fs6KntB0IMLRA51EPsvy88qeYDE=",
-   "pom": "sha256-NqfREgpfdEiRf0BB7HRejvP6aahhCNgmsY3ejoxyskI="
-  },
-  "io/opentelemetry/instrumentation#opentelemetry-instrumentation-api/2.10.0": {
-   "jar": "sha256-qxU1wp+S/Py3Vf35aQTTFxYcauJ9U4Xr6oyOOU0p5vY=",
-   "module": "sha256-1J2QILHe9JzH4Vp9AvoAIGLSd2/RZdyJ8SpL/hCXdGE=",
-   "pom": "sha256-KHIpdPydxrwV+ETuAhYEkhpVtI1aalZdmb7GQkuZ+D0="
-  },
-  "io/opentelemetry/instrumentation#opentelemetry-jdbc/2.10.0-alpha": {
-   "jar": "sha256-nO9Jvc7m0ndyWZUAQXQ2XXT7MV1zdDVbd00j1zvP8Hc=",
-   "module": "sha256-S643TODrEX09xYI5IBRQQf2wPLRz+TuEmrmODGsGuB8=",
-   "pom": "sha256-hchv5iiuk9gYQXQ5oVUtVUj4kMcfTS8KUsBvgq8gDLE="
-  },
-  "io/opentelemetry/instrumentation#opentelemetry-runtime-telemetry-java17/2.10.0-alpha": {
-   "jar": "sha256-eIoK0DsirJr24w+rkQNHCAd0Glqx8lrsAP1HQMSQ8cM=",
-   "module": "sha256-xqxvXJOqGGKNmG7KMw9YcLUPBQ4Wy5u8jt2Af0eoqSc=",
-   "pom": "sha256-1/247cE3DrnctSvBVqFlNRxYdeZZNYhWfzv39MrOues="
-  },
-  "io/opentelemetry/instrumentation#opentelemetry-runtime-telemetry-java8/2.10.0-alpha": {
-   "jar": "sha256-FlgPr5BTL2AXlnesGISpZjrecEf5UEqGcUbQrssyYyY=",
-   "module": "sha256-NoAo0AwQf6M46e3eyYXb284JzyAwkPpxldArDT4U/eM=",
-   "pom": "sha256-1S1lVTYZ50/4xiD9J4wPspBZChhRyVFrumhtKX4nadM="
-  },
-  "io/opentelemetry/semconv#opentelemetry-semconv-incubating/1.29.0-alpha": {
-   "jar": "sha256-KNFmd+YnvROgJJe63cUjX/86TcmJO25xDaXX7n+OkRs=",
-   "module": "sha256-UQnQAW3PUDYkHNqJFISYO+QYwmqPq4c3a6XprAIyxyo=",
-   "pom": "sha256-bGXZkzdvLC9hRrir8BYts2lbnWXteUOYnr1O5nlUHec="
-  },
-  "io/opentelemetry/semconv#opentelemetry-semconv/1.28.0-alpha": {
-   "module": "sha256-a+M8eGFUBbP+AKl/Kq/heNGT8/GXgbsMnS1BDKtMs/0=",
-   "pom": "sha256-WxMz4G1KPsra2LV6BJfZU4gLCL4fTBlKHR5ql2yE5VQ="
-  },
-  "io/opentelemetry/semconv#opentelemetry-semconv/1.29.0-alpha": {
-   "jar": "sha256-qV8a7X4/ZDU+xiXG3vcqDKrwa2xTlw9Xj91RPa/Zlf0=",
-   "module": "sha256-uCvms5s/HXFPu90Te+mLagSeocjD/bPSRP+4YlGYOmg=",
-   "pom": "sha256-ritWG/POdHQlww2QMVMJt1fV/Qn/GVykQE5XSadm8hs="
+  "io/netty#netty-codec-http/4.1.135.Final": {
+   "jar": "sha256-QBhSnT1q7PQES5jHXZqQyRg53fSceqSExayByQoV2gI=",
+   "pom": "sha256-hOlZqAfGtFbRqWumsKvLWnU+YurAaz7HBRyVlJzvXlo="
+  },
+  "io/netty#netty-codec-http2/4.1.135.Final": {
+   "jar": "sha256-qk6Bq1+jt7JD6z6BSqWCqybAc9MbCr/9u1juFQ+knBY=",
+   "pom": "sha256-4sxOas+0UcZDuiccGI4efeWOS5y8hfxVc0cCVXY2T6c="
+  },
+  "io/netty#netty-codec-socks/4.1.135.Final": {
+   "jar": "sha256-7Ho56NfX4iMBQRWgISc/ARw8sej7GHy/uQp0521owlw=",
+   "pom": "sha256-sMQVsEzcrx3WpHh1+9rVzw/IOwWvCPKxB7FjGqFFhZ0="
+  },
+  "io/netty#netty-codec/4.1.135.Final": {
+   "jar": "sha256-clIXEmTbtbuO0453+JZDsx48q8lhROwntogkNdcYph4=",
+   "pom": "sha256-x/uq9/1cQl4MqmAq3EoVS3GJUGKCXWnXl2a75Rp8o70="
+  },
+  "io/netty#netty-common/4.1.135.Final": {
+   "jar": "sha256-JndcqVggcRQDzwZfouwBNKCgT/VBfGiMAjeu5otVg40=",
+   "pom": "sha256-APj/eo9ZfTQW2BCvLvDOuJvSplN4B4oKFsvZwsYfO+Q="
+  },
+  "io/netty#netty-handler-proxy/4.1.135.Final": {
+   "jar": "sha256-dWYQEGMKREaPDoXX7Yvnd5wMsTaf6F0weZztxS6e07c=",
+   "pom": "sha256-M+J5g74rs1p99adBH2G6vdsCscNQr4gSxiIwM/ooD8k="
+  },
+  "io/netty#netty-handler/4.1.135.Final": {
+   "jar": "sha256-JF504EtvTo75iFMVJBLjvxSZzm/PFTKbeYyM42w1N+I=",
+   "pom": "sha256-t0zG6uHhsCQbYtH8WYxYO75QWDrLsEISqana7sAknnI="
+  },
+  "io/netty#netty-parent/4.1.135.Final": {
+   "pom": "sha256-V/uiz0XXFR8AGcEtqX5BRRWpso+vpawzKuQp3GwJAD4="
+  },
+  "io/netty#netty-resolver-dns/4.1.135.Final": {
+   "jar": "sha256-yiVYHkzr1VeX7ztNCVO3XfMsGvd/53G5a/qp5wHNt8M=",
+   "pom": "sha256-jHMY8ZHal4t94Ew9NcnPCbwyy6M9mzUB1zKX4BmRCMI="
+  },
+  "io/netty#netty-resolver/4.1.135.Final": {
+   "jar": "sha256-d90DhllltsErnlIb3eyC8DXK6zMVbgnBWCicUJQxhIE=",
+   "pom": "sha256-RMZCOXM1fpFJek9r2jdSQgaKQDud74N6waCT+GbhXPc="
+  },
+  "io/netty#netty-tcnative-classes/2.0.77.Final": {
+   "jar": "sha256-1JImkwgzYAG3p+ygJwMoLD10yMO0/gjFB4z+/u2n408=",
+   "pom": "sha256-zhFqFKzdkRWdOSF4Ww3mLGKkeW+PQNGe2k4ptrnf9Dc="
+  },
+  "io/netty#netty-tcnative-parent/2.0.77.Final": {
+   "pom": "sha256-ppIc9a05f3dgUNlUMCC/wHNZMv3z8ksUHes+fcDEwLE="
+  },
+  "io/netty#netty-transport-native-unix-common/4.1.135.Final": {
+   "jar": "sha256-p4lQdfESYR0WQKWWwmeKKKq5LVaBwcFHVbEJuJmPmV4=",
+   "pom": "sha256-b6Ovt4OL+/mLfSCErih4Zc2HDez2eSnVjHk1fROwbQ4="
+  },
+  "io/netty#netty-transport/4.1.135.Final": {
+   "jar": "sha256-a95zTR7AcxQu7TGx5ozV1o+/JB4GCzfwehZOXssVYxw=",
+   "pom": "sha256-uXVK9JgypuamxkfcTZwOjHeVSg1c3zoVHuEjM/ikkHE="
+  },
+  "io/opentelemetry#opentelemetry-api-incubator/1.57.0-alpha": {
+   "jar": "sha256-Hi/kmFItALZ01CuduIGfRtRVvVQZN/vUSlqSC4u26R4=",
+   "module": "sha256-tQDwIKtEQObraDF5krwj2D8SvrxWUzs5pWOAo30nFU4=",
+   "pom": "sha256-uh5spvoP8tuVBRNXLRTSml1IwrgzREZDaEiQJ2Qc1dk="
+  },
+  "io/opentelemetry#opentelemetry-api/1.57.0": {
+   "jar": "sha256-iLv8P8yBrzKZ5/ac3cyWcuQQ/890Nei1CkdM8uRUtBA=",
+   "module": "sha256-voyJqtxY6N+ikKkQM1HQapbZgAqEFGbno1SmWwopHOo=",
+   "pom": "sha256-JtNDol9Abj8lTm/cciYEd28H6CPvKRF60bPASTwwzdc="
+  },
+  "io/opentelemetry#opentelemetry-common/1.57.0": {
+   "jar": "sha256-vsdwlUb6Eq/ikh02mFnVwNl2b/mn4ob0QSQbjmXBV4k=",
+   "module": "sha256-FLW9A2HJU5dC7lbJ2d0dY7PJrTU2ZLHhG6xvSyudIzk=",
+   "pom": "sha256-ZJTJvyNq4c9coaFLP4VEeuJDIC4g9fAEGfdoMAl/l70="
+  },
+  "io/opentelemetry#opentelemetry-context/1.57.0": {
+   "jar": "sha256-3DxrZJcMJF92Dor1Iz1IYvgpyIoKHwE1eANac5Dc0pA=",
+   "module": "sha256-veKUbQisbGPlgG/DSxKJwuI5VRpU96fn3tFmlPgizx8=",
+   "pom": "sha256-LS71BdmEG1eTx85bM+A+T64aPh+ckQrxe5xx1hChOyg="
+  },
+  "io/opentelemetry#opentelemetry-exporter-common/1.57.0": {
+   "jar": "sha256-S6CrqHSoiqruYgkUS18UhetIZ8Kz6pA3I2ftYR+tG7Q=",
+   "module": "sha256-TAwTun8cbYFaOvKyioYqFkSSShY94zF7/CgUicC68q4=",
+   "pom": "sha256-FBr/H45bvhn8yKrqYoDDTulYXYKERjDb2rxPPRMxpL8="
+  },
+  "io/opentelemetry#opentelemetry-exporter-otlp-common/1.57.0": {
+   "jar": "sha256-s9f4v6p0wtrZgJ5RoSK0X0WNy6hohLiWTkz7pm02RuE=",
+   "module": "sha256-/fD1VypRy4ivHCtLpPoN7pMzW53SJo4nJPSSdHd8Mos=",
+   "pom": "sha256-Z4Zz77Y+bIPPB4ryWVOMZBqg6adQmI+ua2Bu5Jb6Ess="
+  },
+  "io/opentelemetry#opentelemetry-exporter-otlp/1.57.0": {
+   "jar": "sha256-KUM7fXuiKp0XcC6Y1qzXH3p3RUMoO6XhMeYFUXcjqJc=",
+   "module": "sha256-uTFz/syvvsqaQKfZSnzrFnjpOCTpYe577LeRLO4mpRY=",
+   "pom": "sha256-nE4e1yqWZqTymUKVKmJZFEqI5R5z41KL6lxM81QRpY4="
+  },
+  "io/opentelemetry#opentelemetry-sdk-common/1.57.0": {
+   "jar": "sha256-PuCTCda6UxAWkBmwyXby4rodoy6vPwcx8WhMwvA6/3o=",
+   "module": "sha256-x6WyyrqS+Su6hCwcMy0l12JVoIvT9voGDnYzc5d2q38=",
+   "pom": "sha256-wlmxsFLcNKw/WT9z2dqlg0DeIyWdU7oi8Yx13vimv1k="
+  },
+  "io/opentelemetry#opentelemetry-sdk-extension-autoconfigure-spi/1.57.0": {
+   "jar": "sha256-rtXvloqut35ttJk7QwVzvt2gvuLfH7YvZsDiObFJVRw=",
+   "module": "sha256-kXonuhZy3ephbb14tA6NODUB5RVGvEM+N2PGPLj1C7o=",
+   "pom": "sha256-87ZqmsMnjuPeNTRp2s8hCPNQEyq/yDU0B0bIYrMyiNc="
+  },
+  "io/opentelemetry#opentelemetry-sdk-extension-autoconfigure/1.57.0": {
+   "jar": "sha256-F/kUVKMSXNWWgW9+OSDKbN//U3fCPYoBLlrMvrc5gdM=",
+   "module": "sha256-x2nKK46/ZUxnTL+MPVmxUNwgTuKpOICUY5BAEDArkz4=",
+   "pom": "sha256-+xqqEnx2hvhY/B6hv/C2j4xHAYMt8UhmYfAQM6fgkCU="
+  },
+  "io/opentelemetry#opentelemetry-sdk-logs/1.57.0": {
+   "jar": "sha256-tW/9atlGUMb7YaTyXHy9/ro210LU5H5UHMNMPAwjNwM=",
+   "module": "sha256-hUJKvEeMomh8MyAmUhLxUwQah2OjQ04bbuf0z7LqEwY=",
+   "pom": "sha256-AoTcevsoiOt/+bGIR0LtZv68sBb6GEPuuVLHgiUCKSo="
+  },
+  "io/opentelemetry#opentelemetry-sdk-metrics/1.57.0": {
+   "jar": "sha256-50INM9hqKUkcHRIL1jLMfPzOSZd6mWVJgvbYPJyXQUI=",
+   "module": "sha256-AQDJwhou6ixWL9b8FY/1SZesgmefbmHAF4hr6ywtvrM=",
+   "pom": "sha256-3tRSQgBTVG/XrgbZnMNv0myBZXQDLlf3AB9PRS7PfkE="
+  },
+  "io/opentelemetry#opentelemetry-sdk-trace/1.57.0": {
+   "jar": "sha256-WqmTFLsvtTDv8MJAek8PRFLIU1OkOm7Bmd1cL5s9gmg=",
+   "module": "sha256-Z2NBTTGwtCV5sljfJhSapT0ycf6LGyy9bRwLH7/TFf0=",
+   "pom": "sha256-0UGWR3HezAcwJCQgTWy0f2xyGG6/4RcPav1MCgq6K30="
+  },
+  "io/opentelemetry#opentelemetry-sdk/1.57.0": {
+   "jar": "sha256-n83nge7nlRapoOGhWa4PoEMuhepu5838UUTlofPpKe0=",
+   "module": "sha256-4JCqlpgvXwyUEJSlanOHpsWTpgEfu1EGimw0hnXooMY=",
+   "pom": "sha256-y2UWDqcuxakg9UQZXkbxcgTqnENBnKaQ20TTQmQL1eY="
+  },
+  "io/opentelemetry/instrumentation#opentelemetry-instrumentation-annotations-support/2.23.0-alpha": {
+   "jar": "sha256-vgroUw2xyH8+S1rBYd5hRby4BPWTh7QIU9iv8vTJgV8=",
+   "module": "sha256-CLH0DDu3wpU9oyTu78gPvBD/VyQN7khp+jSn7fzt6uM=",
+   "pom": "sha256-vA5roewe47Uv6HtAGekFR8fJKFKONW1SLil46aI4tiA="
+  },
+  "io/opentelemetry/instrumentation#opentelemetry-instrumentation-annotations/2.23.0": {
+   "jar": "sha256-HfLS5+BfrFoae3b1+92GiUlxfC2lYoaYpjnduak7ZVQ=",
+   "module": "sha256-nBK0ENagSa0RujhLe0dqPtIgILzkFCh/oO8Vz68kSHc=",
+   "pom": "sha256-rkkGRJy0hkCglpYechLEITgQhXzRgjgCsZllOWP/YxI="
+  },
+  "io/opentelemetry/instrumentation#opentelemetry-instrumentation-api-incubator/2.23.0-alpha": {
+   "jar": "sha256-TwaPrZ6mXLHyITylC6FUh45+EshykfLyGCE34mqyXDE=",
+   "module": "sha256-RL2B94a/M6aATyOh+Mc8JkUtthaBlByXBZevZOyBhRg=",
+   "pom": "sha256-9m90kQunj44zgTjTf7JWRTJAenfs0qbZvDjy5d0xT10="
+  },
+  "io/opentelemetry/instrumentation#opentelemetry-instrumentation-api/2.23.0": {
+   "jar": "sha256-xrhqzHzLKmoJea5zrmhupKyKJOZWkSvBaSFrz9h/RLE=",
+   "module": "sha256-dkFyZLbkRKJxiFUh/7OEDVIA0XhtUY+VUzBJWc6lY6w=",
+   "pom": "sha256-VPUktypqRNFUABLo8bFmhKKZZER/i4anFHAqLeLdnZ8="
+  },
+  "io/opentelemetry/instrumentation#opentelemetry-jdbc/2.23.0-alpha": {
+   "jar": "sha256-1y9XMhnvPGthKbSSZz4bI44iMHH8sSaafc4bGtiQXv0=",
+   "module": "sha256-LwZoubg3F8PChoUqPuW1xdmOFlM+9UaVIyMPdLgiDm4=",
+   "pom": "sha256-iu1hiVugrK/lK4UwlME8mTGFBAXAQ9+3OqF8oRu+SEs="
+  },
+  "io/opentelemetry/instrumentation#opentelemetry-runtime-telemetry-java17/2.23.0-alpha": {
+   "jar": "sha256-RIkUTSDp6mdAXjQPOZuEDbaoncvx7Nhe56i+74Filmc=",
+   "module": "sha256-0OYGzfrBdY/L9C2lwC2DRFrCyV7eW5PLwS4SQsxyAGc=",
+   "pom": "sha256-aoOJVUBXdGDI3OHk2tHtDgyU0yd0Qsxk8E46IeezWHQ="
+  },
+  "io/opentelemetry/instrumentation#opentelemetry-runtime-telemetry-java8/2.23.0-alpha": {
+   "jar": "sha256-cd8cBWudylxBB3xw1AKKD0tFwrCJUJcn/P2Gcq+1UE4=",
+   "module": "sha256-GxrZzm+ToreWa07Hei75as2YM80yWvHJIU5fT1rNg0E=",
+   "pom": "sha256-kiePTqtsrVVrmDxWs6Y5W8StE/kQZZBNWtm1iohBreo="
+  },
+  "io/opentelemetry/semconv#opentelemetry-semconv-incubating/1.37.0-alpha": {
+   "jar": "sha256-DOeFyrmyP9PWS6s8htfGBXIyXfhRhLdZ1gacqfMW/Ak=",
+   "module": "sha256-C3aPCGZpcGjUJnHkTq+fhlQ/qWHvU3ejbHWeARkAKzk=",
+   "pom": "sha256-uEJ2Qj1DN6G0HfT1V+ZyDn+n3IOjWAl1XOwo7lKa4lE="
+  },
+  "io/opentelemetry/semconv#opentelemetry-semconv/1.37.0": {
+   "jar": "sha256-aTrW8E8ptLWToEre9fV10os6keo0SatbHh4uXG78bNw=",
+   "module": "sha256-n5Ki2je4aOh2VDgQ75sw7yYk8BBMCuQfnq8XrlwRxY0=",
+   "pom": "sha256-YJHUrhR7iYZgeJqzvjcFXDrvQCP3n2r61tAdWbPuNEc="
   },
   "io/perfmark#perfmark-api/0.27.0": {
    "jar": "sha256-x7R4UD7FJOVd8ZtCTUbSfIporrgBZk+t1PBptx9S0PY=",
    "module": "sha256-n2xOamK43v0UFzrNt9spPQhjU7Ikkj7vYpP1gWGJPMo=",
    "pom": "sha256-IsF1wsGCNmdjDITnMiV2f1lwSS2ObL/7gaZXXbpHLSY="
   },
-  "io/quarkus#quarkus-arc-parent/3.27.1": {
-   "pom": "sha256-r+Hy3BjQ0h4WmNEdMfWvqvH/y2qGBuP/rVWHUOiCzJg="
-  },
-  "io/quarkus#quarkus-arc/3.27.1": {
-   "jar": "sha256-S+KuUy1yMtViIe5+Dl7vDOROCwLFYTlh7f2q+vAl4Uk=",
-   "pom": "sha256-sj5Fn2K/Q4n4CDLsu+S0sndYsatMZjWr9Gc/BIFpC7Q="
-  },
-  "io/quarkus#quarkus-bom/3.27.1": {
-   "pom": "sha256-ic2cgol50N/WCG53Rw+dv2CpvFwC4+I6S4hh6to26vE="
-  },
-  "io/quarkus#quarkus-bootstrap-bom-test/3.27.1": {
-   "pom": "sha256-SuT+6+5SQplL2pTWVuM7oOwm8cl0KD5ivRMAKoDNofA="
+  "io/quarkus#quarkus-arc-parent/3.33.2.1": {
+   "pom": "sha256-xCshBRuutgKKEvAonUie8rvJxt0CMHsYii72qOFQmZE="
   },
-  "io/quarkus#quarkus-bootstrap-bom/3.27.1": {
-   "pom": "sha256-41TAMHxEga56DfKpfTy/f7E9z1gzQmNvXGHPlHdzhx0="
+  "io/quarkus#quarkus-arc/3.33.2.1": {
+   "jar": "sha256-hp32Gsa8D7e/U6uEnYKQuMwGdaPhpt5ivdI0PqI+ZSU=",
+   "pom": "sha256-uQ9lTKxk5vHg6WvS+chW6TDiU7buc0N63sSKHSR9RSw="
   },
-  "io/quarkus#quarkus-bootstrap-parent/3.27.1": {
-   "pom": "sha256-PnAy4WfoK+CG+M/d6cWX4fxMEspy3UgyBuVKwe07Kpk="
+  "io/quarkus#quarkus-bom/3.33.2.1": {
+   "pom": "sha256-+QG+QN/penoy5V+2XDRcFZQ0Cn/ki2sZg4Ag7LUSOGE="
   },
-  "io/quarkus#quarkus-bootstrap-runner/3.27.1": {
-   "jar": "sha256-bkZqKVQOOCGzCHFNhS42nk4pksXmJFu8k/N5aDUf7cc=",
-   "pom": "sha256-LVBxXS6bD71Herqo/X5otezJf5mQ5GWSpdKH5p9nypg="
+  "io/quarkus#quarkus-bootstrap-parent/3.33.2.1": {
+   "pom": "sha256-CNlqHmIj7z5ZIbSpuJiLpCsalVqaCJI7rWSujB3GgQA="
   },
-  "io/quarkus#quarkus-build-parent/3.27.1": {
-   "pom": "sha256-i/dMvx3yTW3Na0BPk5gIs5X4LwV9QBi7iN3XCH1QaYw="
+  "io/quarkus#quarkus-build-parent/3.33.2.1": {
+   "pom": "sha256-RyQ0qO1qOZUStsqJMr9B9EUxeRScTXTN7+MBIbX3ETc="
   },
-  "io/quarkus#quarkus-classloader-commons/3.27.1": {
-   "jar": "sha256-tvj6OuYXuPm0drE0RYEaF5DJVyEw4Iwdw+xUCvAN1Tg=",
-   "pom": "sha256-pVhBcPuOEnunyM58orVoFFiqWBi/diaFO5oXmvEDUQY="
+  "io/quarkus#quarkus-core-parent/3.33.2.1": {
+   "pom": "sha256-7d8qqQmEoCvDI+C/pxQgB5s4kpc7KIcnGiIaYmv/5sc="
   },
-  "io/quarkus#quarkus-core-parent/3.27.1": {
-   "pom": "sha256-AqCmkFLzkc5pJgJXlnyZSC+GVVtphw9TtG94ArzQC6A="
+  "io/quarkus#quarkus-core/3.33.2.1": {
+   "jar": "sha256-Utv8Ma2qWfMTZ3RpuBOAYk4WOV5Na/rtz7PmScBnPqc=",
+   "pom": "sha256-4T++cbM0Su+TBMndNLIRh6ppw1qCXIelXiHTXcSIaWo="
   },
-  "io/quarkus#quarkus-core/3.27.1": {
-   "jar": "sha256-vquzQtI6cQY61ffEsJhdX8lZPxkbmmF2dnGmwrPC1AA=",
-   "pom": "sha256-gMiPhJuvoaJk5c3GDSM03kaZuaep37xh8BKEAQcSwhU="
+  "io/quarkus#quarkus-credentials-parent/3.33.2.1": {
+   "pom": "sha256-rnSiffzzUn4Ad6l41J6Vi0DPXWYv5sWyCm2axivIrgQ="
   },
-  "io/quarkus#quarkus-credentials-parent/3.27.1": {
-   "pom": "sha256-5LqD5xw19ulq6raZ+0Lj9WEeAzAfx6KCRMq/2w1ajDE="
+  "io/quarkus#quarkus-credentials/3.33.2.1": {
+   "jar": "sha256-fH3F4BEPmm6sW4k6VWI5xLcQxnEVTMA3lCOC5UkCGw8=",
+   "pom": "sha256-4/iAv8vzjOIi5bYG6wsYoa/q4gtC6K4sekwyshBar64="
   },
-  "io/quarkus#quarkus-credentials/3.27.1": {
-   "jar": "sha256-RV2rOiUQwoqxAneuY1Ja8mRqSxBaYxnoQadVlOXWvQw=",
-   "pom": "sha256-Ta/o/0o264J9wgLgnpva8Kw75UG/x5RhjPNWP+4nqSo="
+  "io/quarkus#quarkus-development-mode-spi/3.33.2.1": {
+   "jar": "sha256-i+dyKWtQz+SOEiqfxP7B2tkziXo7mOx1wXBFl/rcsiY=",
+   "pom": "sha256-2E3QVyWlDS3Z+jtIXEYjXinKF6N822Q3CWAP4GVie3c="
   },
-  "io/quarkus#quarkus-development-mode-spi/3.27.1": {
-   "jar": "sha256-KYQeqIU8rGPKoDdP70flt4fnLiPLn2kfPcwLaTyaAV0=",
-   "pom": "sha256-08R9mFvm97gLRlOmVcXSpaWCaE6LmdqOrU6DBXhLSjc="
+  "io/quarkus#quarkus-extensions-parent/3.33.2.1": {
+   "pom": "sha256-5lfRUpqWfFJjM2vpo68/v8NP6GwCfa3Vm1lTwgsUc60="
   },
-  "io/quarkus#quarkus-extensions-parent/3.27.1": {
-   "pom": "sha256-AL/j47l8ooM2I4PqlAqQ6GMJ9wDu0r2nPKa/7sFMNAY="
+  "io/quarkus#quarkus-fs-util/1.3.0": {
+   "jar": "sha256-KgxEUSbNcvx5swnKKup6bhHKfRaznl+adVzHyRo905Q=",
+   "pom": "sha256-NGZH3Hnhh5PSCIFV1srtmj+SFYbPCBteOg/wNrGv91w="
   },
-  "io/quarkus#quarkus-fs-util/1.1.0": {
-   "jar": "sha256-UVeS4sJh5wS1wFK+If2qnMQ6pf2FiN9Tzy7dBx/Z7iY=",
-   "pom": "sha256-b3vzqQRLngi5QKZ4aONBjJrTtaUw4L92iMJpTR4jYK4="
+  "io/quarkus#quarkus-grpc-common-parent/3.33.2.1": {
+   "pom": "sha256-kx4t0xTGsn1ywU7n4uGnkMqsRLAc5j3tiPfLwr7FZJ4="
   },
-  "io/quarkus#quarkus-grpc-common-parent/3.27.1": {
-   "pom": "sha256-ATBpJ84MCd1dbs9n8I9+6+TChHoOSoGfd1lEqyMHF1c="
+  "io/quarkus#quarkus-grpc-common/3.33.2.1": {
+   "jar": "sha256-GH8lZHQd2QXH6Al2LArRYWSOLOpT9gkVDSJkdQ2wBLw=",
+   "pom": "sha256-GR7oVTGjelpTsuWJUZnoFaB/njrcKwKUkDRFxEhu6KA="
   },
-  "io/quarkus#quarkus-grpc-common/3.27.1": {
-   "jar": "sha256-tBgyjQj4Dkntr2ElV4n+OSWfdpyBlf4tYc3MCPLQpF8=",
-   "pom": "sha256-t7qidlYUCqTpKQg6m5jbwxWtTdquIMw7jqNghRxGs6U="
+  "io/quarkus#quarkus-ide-launcher/3.33.2.1": {
+   "jar": "sha256-9ZpDfZZ8qOQiKBjol0BSontdcvEg2LhafbNkx3+7tLc=",
+   "pom": "sha256-dPonCdL/1QuVctmy9rCbxYYrqf/VsSvkzJbnuzmoRUA="
   },
-  "io/quarkus#quarkus-ide-launcher/3.27.1": {
-   "jar": "sha256-WGzMWDNhLILgmNcD8f69E8OJKXsizxw79rui7m2XQCc=",
-   "pom": "sha256-sZonPJXUOMg93h052ulF3mOyienRjJezqgAZLifFgUo="
+  "io/quarkus#quarkus-mutiny-parent/3.33.2.1": {
+   "pom": "sha256-7gsw0fWpgwPk8z5Ji5zZOF9J26PPYBDrOYHzy328kGE="
   },
-  "io/quarkus#quarkus-mutiny-parent/3.27.1": {
-   "pom": "sha256-4fDk629gp9colHbBpBYXbC29Yg6pparY9rN2p7gM8t0="
+  "io/quarkus#quarkus-mutiny/3.33.2.1": {
+   "jar": "sha256-c/jLrlHZC0cr3y82h1gKPJk7w4EhD0QvgyhL+eI15RA=",
+   "pom": "sha256-YMPbQBnBzjN1GhVnDHw22aKfmdmuNdFD6UTCS56wXGg="
   },
-  "io/quarkus#quarkus-mutiny/3.27.1": {
-   "jar": "sha256-Wa9V7q4wnBRjRtw0opZAWdEw8YDyDtca8fqbXknreEc=",
-   "pom": "sha256-OBw67j40/cj4cwshiLbXJfkWTzU9oJVYKoIQOFa8R80="
+  "io/quarkus#quarkus-netty-parent/3.33.2.1": {
+   "pom": "sha256-OXCv5DYoncH7WkQ8SVPq5uEmoRTY6eXZ8FS84ndEMT0="
   },
-  "io/quarkus#quarkus-netty-parent/3.27.1": {
-   "pom": "sha256-ZJ3QhMKK1c0ybVhKcD7O8MZoqpEMHh2lPZ1yFNzJ+kI="
+  "io/quarkus#quarkus-netty/3.33.2.1": {
+   "jar": "sha256-7rwC9cTxkXyXJKI9NK9CCeKC24CQ7d6XbFSdzVk5BwE=",
+   "pom": "sha256-yrgwj3CV/hMunT/wvYH901UjLQ6z8HA9GFhtfH+r9AQ="
   },
-  "io/quarkus#quarkus-netty/3.27.1": {
-   "jar": "sha256-eOuqYoIrJk0n1WsHH8W/Wej1FRn0gqzMGjsKkOasxXY=",
-   "pom": "sha256-aoNgfiRQ3/ySdDIQz2KHsfVVkykRiXvlfEEjCjdk7n8="
+  "io/quarkus#quarkus-opentelemetry-parent/3.33.2.1": {
+   "pom": "sha256-EhljK0SalG/osWI92BdtPyyujhMNf4glNFbjzKE17v8="
   },
-  "io/quarkus#quarkus-opentelemetry-parent/3.27.1": {
-   "pom": "sha256-FDRhOYZblfU3H78qu7Kaeg/hrhC1qMRdKZcBJtRjEZc="
+  "io/quarkus#quarkus-opentelemetry/3.33.2.1": {
+   "jar": "sha256-jmm+cGCCcneraq4e5nuZeiEX3mBBe32C1ZKCEL3BXuQ=",
+   "pom": "sha256-k3/spn0+3c8waO8wDQEYJaw+YTlL32Q+UtM5bdDhLSg="
   },
-  "io/quarkus#quarkus-opentelemetry/3.27.1": {
-   "jar": "sha256-TccC56imxwSa79eSZsM1j3D1z8bpAFHXx+Epz1VzUTQ=",
-   "pom": "sha256-EhcHh+DF3S6/FtlXeQ95eImZSedMBG6AzFwr7kWbC6A="
+  "io/quarkus#quarkus-parent/3.33.2.1": {
+   "pom": "sha256-awJs7YJhjdC9WOvGIKXHxtYD1YFpcMpX+VyhdJzO8ks="
   },
-  "io/quarkus#quarkus-parent/3.27.1": {
-   "pom": "sha256-aQJC4vk6U1kcqebmETu9x6BuaHcVI2gxVlcHeD09rFE="
+  "io/quarkus#quarkus-project/3.33.2.1": {
+   "pom": "sha256-QxiplA8ad4RQSM6a2w2FQIjGZ87oPURGns1nYnQ+5Pc="
   },
-  "io/quarkus#quarkus-project/3.27.1": {
-   "pom": "sha256-XZ2SuvTsWMF+8kyCuC/Mu1otcV17P6qV8QfrAOVx2fM="
+  "io/quarkus#quarkus-security-parent/3.33.2.1": {
+   "pom": "sha256-hx7eYeqiobRpYYREABU5+CFaWAtg59p5YAw7F7UX/A4="
   },
-  "io/quarkus#quarkus-security-parent/3.27.1": {
-   "pom": "sha256-/rbLSu0vEByzvOoa89+gLoHfQEXM5A3VCDTsrDaJBa0="
+  "io/quarkus#quarkus-security-runtime-spi/3.33.2.1": {
+   "jar": "sha256-wP8h+8O9Zuz02zgqeET96xRH3HThMGyGvreBZVXHpCU=",
+   "pom": "sha256-beVMczSSqEFCdm9V7KaaT1X8dFq38u3Gw5It8/ySCoY="
   },
-  "io/quarkus#quarkus-security-runtime-spi/3.27.1": {
-   "jar": "sha256-bahwghgxPVoHqybwm3ARXMf8fan17WviCwQTMHwOTUA=",
-   "pom": "sha256-eDWfYKR6nRue9h/VFOQ6ZSG2nymsfLTcAgtl8kZDbdw="
+  "io/quarkus#quarkus-smallrye-context-propagation-parent/3.33.2.1": {
+   "pom": "sha256-X7CMf1sQ1HSEaBY96BXXbVEDqtzMUPReJ+Ba56HoJ34="
   },
-  "io/quarkus#quarkus-smallrye-context-propagation-parent/3.27.1": {
-   "pom": "sha256-bIPmNx+8faZa7GzEk2xgi8hTudJMpcX/7Ku48hBIPSg="
+  "io/quarkus#quarkus-smallrye-context-propagation/3.33.2.1": {
+   "jar": "sha256-KzK/td/+0a/o+JiN6lgF/9490VSSiKYvO5OQdcwSUIk=",
+   "pom": "sha256-7meqYI35GZSIfNGmeVWtBfbOscxvlFqlmlAsGlm50UA="
   },
-  "io/quarkus#quarkus-smallrye-context-propagation/3.27.1": {
-   "jar": "sha256-78RAqAHk8YcLVRxj/87yT2O7TFxtbwHxiP71ddCagv8=",
-   "pom": "sha256-DbWuY2oMAdOI/oXi6Aeh4S/B4NqGAN4nJyMpgy2BYFI="
+  "io/quarkus#quarkus-tls-registry-parent/3.33.2.1": {
+   "pom": "sha256-Kv3g4NcHOd1IdOiVHScr/dg5B4NBwssxUrKcgTTBnoA="
   },
-  "io/quarkus#quarkus-tls-registry-parent/3.27.1": {
-   "pom": "sha256-8PmG4m64Xu7/YDJ7nslzA5pVlNibbXk+sw5Hw2Nujtk="
+  "io/quarkus#quarkus-tls-registry-spi/3.33.2.1": {
+   "jar": "sha256-qWln5wBm4B9vv+uOGnSQ59y77dg/bwHwL/FyaAypuy8=",
+   "pom": "sha256-/FKXJ+6reHdvbXd+sBrMT+6vle7+hCc3UnxM7IvrRQU="
   },
-  "io/quarkus#quarkus-tls-registry-spi/3.27.1": {
-   "jar": "sha256-AcDTssFYrwsKZRRLj82akg84+LV/9sgTe16NikVOEJY=",
-   "pom": "sha256-4P0BVMC8mvJ5gr3wZHnPhXLK6VxXdJjCFk372ylkqJI="
+  "io/quarkus#quarkus-tls-registry/3.33.2.1": {
+   "jar": "sha256-NEpIEA9Qb0g6l5iktMBOtSZ4ZAG58BgRPkENyTYOMek=",
+   "pom": "sha256-rFrFp0Chyn+h56rAif0IsjrIuAiwOaQYh5GJs7dxC+s="
   },
-  "io/quarkus#quarkus-tls-registry/3.27.1": {
-   "jar": "sha256-RM8NWfK1aDU9s8xAa9cnF0n4wZ6X3Q1glm8oQ1yfXAQ=",
-   "pom": "sha256-joJAcS7zcwoLie7o/XmPCWjTEoTKrgxbhP9KOXzyqYU="
+  "io/quarkus#quarkus-value-registry/3.33.2.1": {
+   "jar": "sha256-SRl1NJwm0UZUXO99lUb+qrFKDD04da87NSWgUbnTObA=",
+   "pom": "sha256-Ecqzbzik7I02WHtKH/BmRjYhkHaGaRqSiC7vCbI2qMc="
   },
-  "io/quarkus#quarkus-vertx-latebound-mdc-provider/3.27.1": {
-   "jar": "sha256-lYG3JcmSE5QU5w0yddTBFteOr5+76NkmbmZCVU48vIw=",
-   "pom": "sha256-7cHLybq1IlWyKODz37U17bnkeEsfA/F2Lk8lCxeeC0E="
+  "io/quarkus#quarkus-vertx-latebound-mdc-provider/3.33.2.1": {
+   "jar": "sha256-N3CTcTqhPR39XDqdcv3IoUJcELxA2GkH0w5GYu9VRcA=",
+   "pom": "sha256-4j19IaQQsu1qQPlGdnHX648l6/i3l2x8dZm338/LY/8="
   },
-  "io/quarkus#quarkus-vertx-parent/3.27.1": {
-   "pom": "sha256-vraDDs16B9havTqUhKmBYMyiKwfiHzafHBOs4Rv7Moo="
+  "io/quarkus#quarkus-vertx-parent/3.33.2.1": {
+   "pom": "sha256-aiHuuqjp5QaEHsEIYOCxks6F4f4qqX/uWNNrEVHIUkk="
   },
-  "io/quarkus#quarkus-vertx/3.27.1": {
-   "jar": "sha256-MXhCvYIKlsoVWeVjPJ/qUGWGOqm4ShZWJa4QzOe+7gU=",
-   "pom": "sha256-ipj01ZM9buhM4iYAkvVTmhJ69Zb9LEp5Sp0HjQTSI1s="
+  "io/quarkus#quarkus-vertx/3.33.2.1": {
+   "jar": "sha256-sjIWR/Jtl+screzbcacr2axq5u0KhPFtZLP4sywlZA4=",
+   "pom": "sha256-nRiq8kSPuaLrjLYpCdoXQ0Jh05nawpqZvN7+s/K2Ggs="
   },
-  "io/quarkus#quarkus-virtual-threads-parent/3.27.1": {
-   "pom": "sha256-tbV3LVxACcbKSif/FSPxnuwREInFliWTb4eEaEaKCHI="
+  "io/quarkus#quarkus-virtual-threads-parent/3.33.2.1": {
+   "pom": "sha256-v5sn2OPRR0Pt52X+d/L6rrkXDUx/gFNSnlsdTTKhz00="
   },
-  "io/quarkus#quarkus-virtual-threads/3.27.1": {
-   "jar": "sha256-nFsg/8wBVE6o9Zafk3VrlvcYff/hm9B3n474OMhzchM=",
-   "pom": "sha256-D7dc1AZNuhnkns7sSQC8mkY24aMtdC5K8cYIgkFMUS8="
+  "io/quarkus#quarkus-virtual-threads/3.33.2.1": {
+   "jar": "sha256-l8XvDaWmwdrhP5+jyk0y17KQ81bMuvH2edFyDKX7TrA=",
+   "pom": "sha256-gfX9zQfTu0Vu2CRrRDfAQYET83kUbm5/wjgKUQj/Tm4="
   },
-  "io/quarkus#quarkus-websockets-next-parent/3.27.1": {
-   "pom": "sha256-M7QoaUhK3FVN1LL+C9A8eKOK82nHtWM59AJGJylvtHw="
+  "io/quarkus#quarkus-websockets-next-parent/3.33.2.1": {
+   "pom": "sha256-rPjORafKSBPEQqF1S/yszLGeAESmXPL/AVARxLEcuzA="
   },
-  "io/quarkus#quarkus-websockets-next-spi/3.27.1": {
-   "jar": "sha256-ieUFqGTfVK/smA2Sx4GoPUCUWHvlHOBqXUr5RouJYQ8=",
-   "pom": "sha256-ir5mMbxgTbc5CKl+VT8xEbQG0j0YFg7lvuzmSpgc+2I="
+  "io/quarkus#quarkus-websockets-next-spi/3.33.2.1": {
+   "jar": "sha256-sRAH6BsJ6rrZcCWEiMux+UWM/K1E3FIhFB5oDBA6EyQ=",
+   "pom": "sha256-HPV4uyz/Jp7YuUHotFSzHJuirmrS533Qo31P9ynaOKg="
   },
-  "io/quarkus/arc#arc-parent/3.27.1": {
-   "pom": "sha256-RLsMrAX3FOcOWQ7t39YS7AJo0clPMLgp0JS+KGobLf4="
+  "io/quarkus/arc#arc-parent/3.33.2.1": {
+   "pom": "sha256-99289pQ31gxiR0Iv1/1/Ki2F+aIteF2Dy7fX8wBocW0="
   },
-  "io/quarkus/arc#arc/3.27.1": {
-   "jar": "sha256-QNVht1tRjvE3aBA7Ees//i6lII4z2xERvQSr+wsE0Zg=",
-   "pom": "sha256-QvLyd1g/azcc1ZtnTZBMI3NC5ksaXcKtHcdwpOVGMsc="
+  "io/quarkus/arc#arc/3.33.2.1": {
+   "jar": "sha256-RYFYV+ESKkQBZhodjOvlUDlcjDKc8Qcd23bQ659Pcog=",
+   "pom": "sha256-JUKpVLk0mY8miS8mxLFbP1zIrj0DCScUqdd8OnReue4="
   },
-  "io/quarkus/platform#quarkus-bom/3.27.1": {
-   "pom": "sha256-HSMAeLG5ZadDG4+U+JqlQfsxKs//zlAppjKh9RbXoIU="
+  "io/quarkus/platform#quarkus-bom/3.33.2.1": {
+   "pom": "sha256-qkTZi1OaFfjM0g4bBHD67EqJ12j6koOlXHlphH22XOQ="
   },
-  "io/quarkus/security#quarkus-security/2.2.1": {
-   "jar": "sha256-tQIPb8xQbS23HBesaFTMOpB4wLc5UpGASNHyy7Sn2Pg=",
-   "pom": "sha256-61QM6rzfhW8vhd1hzXDVDrIYSPb6mMFcSR/5ngWVZ+o="
+  "io/quarkus/security#quarkus-security/2.3.2": {
+   "jar": "sha256-kXag5biNeymrKLUTfVcC1EokjaPX5/qA8bidTsZPkpo=",
+   "pom": "sha256-FydEaLkxhnRL6isYowD+SZYnBoTPeTcGdN4swAQTBNE="
   },
-  "io/reactivex/rxjava3#rxjava/3.1.10": {
-   "jar": "sha256-6fJW+egFVy3V/UWxQNs2DX3ERNDDgwSbLT1+vwXYSqs=",
-   "module": "sha256-rwV/vBEyR6Pp/cYOWU+dh2xPW8oZy4sb2myBGP9ixpU=",
-   "pom": "sha256-EeldzI+ywwumAH/f9GxW+HF2/lwwLFGEQThZEk1Tq60="
+  "io/reactivex/rxjava3#rxjava/3.1.12": {
+   "jar": "sha256-GAikM+9V3MKWVSPlEquRSl0NcnIoomg+11WdfMz0Tjc=",
+   "module": "sha256-2jn02k/u133+ELmAnVyysvO0Ra6nG2nhUjKkJpiThzs=",
+   "pom": "sha256-chJrr7gKEse1WFJNCRkj5pYSODxHQay34Aw1ybBUazQ="
   },
   "io/setl#rdf-urdna/1.1": {
    "jar": "sha256-xXoq5VG9MB+E+vEBAlHZZRCkDisA2IPobN0tDfpvAa4=",
    "pom": "sha256-A9Ntu7P+61HJhioDg6G/JMnvI/3MM+IaPi3iAxE/OF0="
   },
-  "io/smallrye#smallrye-build-parent/41": {
-   "pom": "sha256-cMa/huHu5E1o5zmJYoghjLU6mtI+GNJHp5FBXKdyfGU="
-  },
-  "io/smallrye#smallrye-build-parent/42": {
-   "pom": "sha256-FBJFawNFSQ+NC00L5SnQSh1Y0Z1a2FvzHDdAwT+Q1t4="
-  },
   "io/smallrye#smallrye-build-parent/45": {
    "pom": "sha256-1vPL5JFUM6LZ9bmsEjjul17d+7En3yDbdpRpCKBMXys="
   },
@@ -651,36 +765,33 @@
   "io/smallrye#smallrye-build-parent/47": {
    "pom": "sha256-1xrwHMwBPiiKiVx5tegErdaADy3r6NWXUSAaYsqt5Bk="
   },
-  "io/smallrye#smallrye-context-propagation-api/2.2.1": {
-   "jar": "sha256-oTFH8wXUh5B0wHOt/YYdBwdieLGPH4AQrNgf2KIfXLk=",
-   "pom": "sha256-Xv/VEJ3oz9ZYvhkePAgHx9ri8OOcFIZslJzY0JxalWk="
-  },
-  "io/smallrye#smallrye-context-propagation-parent/2.2.1": {
-   "pom": "sha256-5unin/Ow22Q+mTxqico0Edh7FxMlbOd/3yTn6hcIxps="
+  "io/smallrye#smallrye-build-parent/48": {
+   "pom": "sha256-mV9fXiCWxo9U/P2jCQ0SCSw/K0L6Q7EqSEsYBhseZJA="
   },
-  "io/smallrye#smallrye-context-propagation-storage/2.2.1": {
-   "jar": "sha256-OzR7tXyOyT7SN1rnjySQj6C1QaEQ3oCv22PzJaXIpwU=",
-   "pom": "sha256-Z5IMHn2OUknNWtW2siSG10hnnAYml6unH7a8YHPrRxg="
+  "io/smallrye#smallrye-context-propagation-api/2.3.0": {
+   "jar": "sha256-2gvCc1iM77R46YxOE39lzDlKVCU+NWhNXZFwYP3EFHw=",
+   "pom": "sha256-9xmSSU7c+HfDpy+8pRRssYniCE3Zz/43K6wYt2dbD5Y="
   },
-  "io/smallrye#smallrye-context-propagation/2.2.1": {
-   "jar": "sha256-kfolPYvZA2cvMLm80DqX8DpzSZ9aftH9PQPQT1NIVJo=",
-   "pom": "sha256-THy3aKr/jqdJXTUy9VVqP9wjaRas02QbF3745PJs2OY="
+  "io/smallrye#smallrye-context-propagation-parent/2.3.0": {
+   "pom": "sha256-mFLWBLp//u3j9R5qCb/YWYWccRZpKyQjmGI33gwXHlA="
   },
-  "io/smallrye#smallrye-fault-tolerance-implementation-parent/6.9.3": {
-   "pom": "sha256-ZVqovQk90r2ER3clp+IuJFvrUzHhXUpuX9W4rhH66p8="
+  "io/smallrye#smallrye-context-propagation-storage/2.3.0": {
+   "jar": "sha256-D7aFUAuDO4Gck0FH8NLwqwA5ffGWRCqj+gsabZYt7dA=",
+   "pom": "sha256-HAzQqz877XREWjkn7IFMcinBvMuZsS/AMBJpLf4EcqM="
   },
-  "io/smallrye#smallrye-fault-tolerance-parent/6.9.3": {
-   "pom": "sha256-r/x2bbL5uacuQnzsKg0tZn0Lq5CohWTmPxv62is8yGA="
+  "io/smallrye#smallrye-context-propagation/2.3.0": {
+   "jar": "sha256-vH2DpibZLSI8n0ecJMgOCd9MgBeBE0rOnYJoA7j46v8=",
+   "pom": "sha256-C6mz7ctQe91bSMS7+Uzsk3p1eUG0P4eWdFpFHOXB91w="
   },
-  "io/smallrye#smallrye-fault-tolerance-vertx/6.9.3": {
-   "jar": "sha256-QQh8osz5wPJY3zY59uT5WbeRFZbQ8XXulCeNWbxIhKA=",
-   "pom": "sha256-hhpJklfkS8MRa9DJANGSPAzHh8JI3RzG7YMm/4EvCXk="
+  "io/smallrye#smallrye-fault-tolerance-implementation-parent/6.10.1": {
+   "pom": "sha256-+aGtO+iGanBEGc9OjBS5bW4YYjf2nF4K9FcvUupAYgM="
   },
-  "io/smallrye#smallrye-parent/41": {
-   "pom": "sha256-ioaQNk3oDebPDRAahYPpMb6E4Ej6OHw5i79upl8lrQw="
+  "io/smallrye#smallrye-fault-tolerance-parent/6.10.1": {
+   "pom": "sha256-1SWbVN62WG+1QC657jw1lEq9QmJwDRsVm419rIaWeDo="
   },
-  "io/smallrye#smallrye-parent/42": {
-   "pom": "sha256-EGQjW60r3LUZiEslMIbPyqQ0Ft20fExszkIVadt5ooU="
+  "io/smallrye#smallrye-fault-tolerance-vertx/6.10.1": {
+   "jar": "sha256-8MQWUoSJP0R3yLErJwLx9vjksKQwGb/pjh0P5UrXP/I=",
+   "pom": "sha256-69p3Zq36Aayo3dXTjguUlfc62j9zyLw21Wa1Wo9yiNM="
   },
   "io/smallrye#smallrye-parent/46": {
    "pom": "sha256-SwaHf4gDT1Nv8tl97y0zlQq2ROCZFWOb6lOPasl+je4="
@@ -688,177 +799,164 @@
   "io/smallrye#smallrye-parent/47": {
    "pom": "sha256-5kq1jZ4QolJiHzARt1x+dbNHmlvOiBoiuO+msH4EhDI="
   },
-  "io/smallrye/certs#smallrye-certificate-generator-parent/0.9.2": {
-   "pom": "sha256-8aCsVJaI1GhDzzDhM3F6Gck17ytxXVemI6lfpzyjG2c="
+  "io/smallrye#smallrye-parent/48": {
+   "pom": "sha256-x6slgkLuLRZ9SXfqPvsUGhcmDuBpFkj5gqPYkIYhRUI="
   },
-  "io/smallrye/certs#smallrye-private-key-pem-parser/0.9.2": {
-   "jar": "sha256-S6mOku0gNZPYfjhKHgn6lsGMkBc6YXD+pxzyOhycUoY=",
-   "pom": "sha256-xGmWD+xR7AjjvWN3l2QsRK3yIAFI0x6DJCLmU6XN/o8="
+  "io/smallrye/certs#smallrye-certificate-generator-parent/0.9.3": {
+   "pom": "sha256-uOEbIQsoHRBGBpG0/3+gDPzY4ImYH8WTheqBEHUgmw4="
   },
-  "io/smallrye/common#smallrye-common-annotation/2.13.9": {
-   "jar": "sha256-rT7/FbRvv4G7yVMVFEZAd0veeBfC51mBIwof4563Qpo=",
-   "pom": "sha256-SFvgX+ekxY65Ejs7GOv0QO5jwAHwaG65RJoQ9cRz6ek="
+  "io/smallrye/certs#smallrye-private-key-pem-parser/0.9.3": {
+   "jar": "sha256-wAAS8+kR5tvAYFm8fVJKBDcVBznDK+y7JZt47PHnWAc=",
+   "pom": "sha256-QCe8sGdxrn2nNsSG111LLk55XjKl3O65RML/y5zx/+U="
   },
-  "io/smallrye/common#smallrye-common-bom/2.12.0": {
-   "pom": "sha256-KO214eRveaA0DEcf1MV3AV7+xXqcDC7wP+lNsuMh+vA="
+  "io/smallrye/common#smallrye-common-annotation/2.16.0": {
+   "pom": "sha256-1PWc2tYsqoCQ/r2V+6XiK3xoYi4DJC75lk4WLPzOYp0="
   },
-  "io/smallrye/common#smallrye-common-bom/2.13.7": {
-   "pom": "sha256-ONZLzK+YWJ7WHBXQo4w7Z6WQytJS/Hef5SZgk++Da7w="
+  "io/smallrye/common#smallrye-common-annotation/2.17.0": {
+   "jar": "sha256-llnh/Rih93bdOF1vKxtWWW6w5xb+WlYrkQys3dJwJb8=",
+   "pom": "sha256-OMmX+O/wE7R9YFYoNH5ix/S0MtkcnAAMMj7AbgNb8yg="
   },
-  "io/smallrye/common#smallrye-common-bom/2.13.9": {
-   "pom": "sha256-0HBc+5T145lqWx69/t6T9JGe86VS9nwcccsf0gbleRQ="
+  "io/smallrye/common#smallrye-common-bom/2.14.0": {
+   "pom": "sha256-V/8fgoHTWxVSzuNPPjyKBb7RjVOLoXcCZkk8zpIAj6E="
   },
-  "io/smallrye/common#smallrye-common-bom/2.2.0": {
-   "pom": "sha256-qLCcNrWIuSXIMKhUV+75cVVOQk4H6wu+1GnGruoLiAk="
+  "io/smallrye/common#smallrye-common-bom/2.15.0": {
+   "pom": "sha256-/9t72ZSP9kfBxCv2A6Hfju9ABgTncyxFlBHq72pBjdY="
+  },
+  "io/smallrye/common#smallrye-common-bom/2.16.0": {
+   "pom": "sha256-NnTqj72NpWcbshWi+4txOIf6CIhZe1vQLqX15NtDWtw="
   },
   "io/smallrye/common#smallrye-common-bom/2.4.0": {
    "pom": "sha256-puGY/JfU0KDHsxCSPhkTTjS6+jHmpG6CcmYDwLxeYow="
   },
-  "io/smallrye/common#smallrye-common-classloader/2.13.7": {
-   "jar": "sha256-UauhPN7KCsXFLwPBgM+ovgm3BSYVM/9wKIxt8BpFeds=",
-   "pom": "sha256-PgSr+3GjSeEcYi8sYv5Ac2Nx7buorTcgLwf9JbnJN4k="
-  },
-  "io/smallrye/common#smallrye-common-constraint/2.13.9": {
-   "jar": "sha256-x11vzsuGdIAQbtFmB/A5MHiIOMT9lZ0R4FqRbl6uOgE=",
-   "pom": "sha256-atuj2SyHn4RCf3M5FqHGSvF4xjirIUVBd/kYMXPj0EI="
-  },
-  "io/smallrye/common#smallrye-common-cpu/2.12.0": {
-   "jar": "sha256-nR3X1CNMWNiRmNd3+hxretVTNm9fY1S4HNwjIE73cJA=",
-   "pom": "sha256-++jCL2Z7E7lT9AFC5AWZmMBunYdM9jxZweAlErHvBoQ="
-  },
-  "io/smallrye/common#smallrye-common-cpu/2.2.0": {
-   "pom": "sha256-0mGDziGlS1zTx9LyEZ18DDFLgs5OLXWsXHze+sQBK4M="
-  },
-  "io/smallrye/common#smallrye-common-expression/2.13.7": {
-   "jar": "sha256-QF4QVDL9FaTbTTzx+Q9bIRfSEohb4p4D5haG5NkZQPQ=",
-   "pom": "sha256-NEoEFG5anaEB6JLhnh4ThyxQvRAkKxudJX3/zkBXQa4="
-  },
-  "io/smallrye/common#smallrye-common-expression/2.2.0": {
-   "pom": "sha256-1uROh7ttspfOvjlga2s3qaLbDTShf2sLmZxAWDsNL1o="
+  "io/smallrye/common#smallrye-common-classloader/2.15.0": {
+   "jar": "sha256-SpymW1/NOqxRW7IyIRYEA4eQdli3W83cpjDfVNdELeA=",
+   "pom": "sha256-Hc02PjUsAacTz/W0AvGrmS2hKvhja5jtVxbQcV7ebH0="
   },
-  "io/smallrye/common#smallrye-common-expression/2.4.0": {
-   "pom": "sha256-wBzAQOvkRjOSkKdFwFvU4nykStE1TbF/g9VpXEMeErk="
+  "io/smallrye/common#smallrye-common-constraint/2.16.0": {
+   "pom": "sha256-Qz1F6n8YD091bOivnTivqzcfxRpb5UvUU3i38pJPOzY="
   },
-  "io/smallrye/common#smallrye-common-function/2.12.0": {
-   "pom": "sha256-dYYLzV8fA29BYMyMqrNw55t2iend1Q0hDHey8gtBpDg="
+  "io/smallrye/common#smallrye-common-constraint/2.17.1": {
+   "jar": "sha256-txhSnO1YgiSf/u+mk3EPpUF40cfnvNk4tMDnWBL6JGE=",
+   "pom": "sha256-7DMcBvA9boCO0JjGOFpdyay6ZKVOMUBpDG75b3a/bzM="
   },
-  "io/smallrye/common#smallrye-common-function/2.13.7": {
-   "jar": "sha256-xj4w9o6RJSiMT8DXcrpWHnKSjStsKiJYHM1GbfRaFz8=",
-   "pom": "sha256-8s3BlLdddMAJQzF6Kquv0cpz5w6XmX3qw5NZHRaq7N4="
+  "io/smallrye/common#smallrye-common-cpu/2.15.0": {
+   "jar": "sha256-CjoX0oKMlG8PE8oS+0JOEuwQKHPdgIb64lMAO/i9scw=",
+   "pom": "sha256-LmcyTl6SeVyxTLmmmPjX39FUoXXqUZ9NBf4OpZvkhbs="
   },
-  "io/smallrye/common#smallrye-common-io/2.13.9": {
-   "jar": "sha256-YTJRL6HDLqY7nw2stfuF9dQY8ltwh9iNtu0pRWCoiOs=",
-   "pom": "sha256-qmB8FWWNw3VPNWFw0ChKzMv/Zrk3NxxXiVwVdoCN8EE="
+  "io/smallrye/common#smallrye-common-expression/2.15.0": {
+   "jar": "sha256-anaGhySs2LV/tivp2qQqzM8MAhB8gxpxEsINhRnUReg=",
+   "pom": "sha256-3rsF98Ahy1nZ23xUHKyyxb0qxIEnzpZdx7X9evRBHkU="
   },
-  "io/smallrye/common#smallrye-common-net/2.2.0": {
-   "pom": "sha256-Jamu9WCWh9aY0pXM6SMr+10GTXH80kb/I90yHXGFhas="
+  "io/smallrye/common#smallrye-common-function/2.14.0": {
+   "pom": "sha256-naC/5qtDYqtfbJjMayVuVBohHU9hYR1DIQS1mp5Nbig="
   },
-  "io/smallrye/common#smallrye-common-net/2.4.0": {
-   "jar": "sha256-wwPBS2+Nz+u7O/IwwcKU5MP5kOBgtKLHDo/86jyabe4=",
-   "pom": "sha256-oLeuxpBtgIykODX1QIJb9Dr0HkNX3Me6dcvHfuWnqLM="
+  "io/smallrye/common#smallrye-common-function/2.15.0": {
+   "jar": "sha256-vO9VHt7vdnZ/4NsPXA8VIxfupHDIcysbCo1Dp6oF+IA=",
+   "pom": "sha256-qXLJ4Wn+HXkfMJr9VoAc74uT440+47LV43Dnfh3Uthw="
   },
-  "io/smallrye/common#smallrye-common-os/2.13.9": {
-   "jar": "sha256-jeGEbKBnSimc1sN/ZpFM5yVpAZtXBiZ6o5Y85o/YezY=",
-   "pom": "sha256-/VEGxFrO4x3T4EHrCDwmAhplmKAwLqy2hnrGWOsiU0E="
+  "io/smallrye/common#smallrye-common-net/2.15.0": {
+   "jar": "sha256-NdDk0i1Ag2nNamwUdNsXnrfUgRhJ9v1MyW6HSPMBOc8=",
+   "pom": "sha256-DM8AnvuusAAYHDItKVSk/mCNrObABdrJBua+h3UU/VY="
   },
-  "io/smallrye/common#smallrye-common-parent/2.12.0": {
-   "pom": "sha256-Lgu9gF58//pkt4GMZmEetxMSC/EiijO5MUeaFhw3VCs="
+  "io/smallrye/common#smallrye-common-os/2.16.0": {
+   "jar": "sha256-4q2IIzZccO0qxl0YpIo+kHgWxnkJbXFmNEifHnb8e5Y=",
+   "pom": "sha256-tWJHQJtGtULpUoC/lasBiZ1JVSC/U7YVO7Q1BvZsg/E="
   },
-  "io/smallrye/common#smallrye-common-parent/2.13.7": {
-   "pom": "sha256-HekbICMWPsNipJy1t+4sfdx0n5xJUZuvx9W4RnqWMxQ="
+  "io/smallrye/common#smallrye-common-parent/2.14.0": {
+   "pom": "sha256-UZcefyokqgPu9JuY7+t0dJS/vs4YzRrp+ZYP/X/pZwI="
   },
-  "io/smallrye/common#smallrye-common-parent/2.13.9": {
-   "pom": "sha256-98YjrNoF1DADFDNl04nV4UY8i1KmDv2uTvKzD2TSBfc="
+  "io/smallrye/common#smallrye-common-parent/2.15.0": {
+   "pom": "sha256-CKoRG1tEQmg2eRD82tKY9czNUuCPSfpdYOBb847Hs6w="
   },
-  "io/smallrye/common#smallrye-common-parent/2.2.0": {
-   "pom": "sha256-JMv8O0a0/z97onRjG26HpkFt0rKzCLfu7JarZYHeBJc="
+  "io/smallrye/common#smallrye-common-parent/2.16.0": {
+   "pom": "sha256-FPPyHamH26rnAwqMgRgi1trZjSddtnsujMxPuez4Q04="
   },
-  "io/smallrye/common#smallrye-common-parent/2.4.0": {
-   "pom": "sha256-snO2sOWvRzileVZ+dA4krJON7RD45EbT26GQ9xhkT+E="
+  "io/smallrye/common#smallrye-common-parent/2.17.0": {
+   "pom": "sha256-+5P84gxdqcv1iVEtN03Dg1sO9FOSoIuzGdaVPr/VjJg="
   },
-  "io/smallrye/common#smallrye-common-ref/2.2.0": {
-   "pom": "sha256-/Ix5ya3YlCcd7MU2ZM+mNevQV/XIZu7kqu9046VKC3o="
+  "io/smallrye/common#smallrye-common-parent/2.17.1": {
+   "pom": "sha256-JpF05ce0SHQFFRRGI3kbdZQb3wKrEhmEV666vM0qBtM="
   },
-  "io/smallrye/common#smallrye-common-ref/2.4.0": {
-   "jar": "sha256-uZAtmbUqRjzDhREF3d1Y1A9YBzUGSLmWrhYasUEjQnw=",
-   "pom": "sha256-wMVVPQElarUrmuLe57dismveONfMkHaddTWM8+Cpo4Y="
+  "io/smallrye/common#smallrye-common-ref/2.15.0": {
+   "jar": "sha256-f+9zPIRorW4lXhs8IYaVRMxu01TcVTxOfPdbm8PLqGY=",
+   "pom": "sha256-35jiLhCQSoalNuXcZP7Pl3vJPiVQz67eYRPvWNZEfbM="
   },
-  "io/smallrye/common#smallrye-common-vertx-context/2.13.9": {
-   "jar": "sha256-LwDDSoNFiipQVkJZNJnm4FxQlpTyMIcyr13ZFgrRBU0=",
-   "pom": "sha256-wCsRlq7H/o/kqsXkYgZXvgZXbiq55EjXZMw09N9Hh0w="
+  "io/smallrye/common#smallrye-common-vertx-context/2.16.0": {
+   "jar": "sha256-IcSdj1PxPqDV/h4E35CYZipzAaZGR4XEIa1wF0YSxC0=",
+   "pom": "sha256-vGtYGB0galbV9NX3g9qVHwIXu8jRL+DOqjnlL663yK4="
   },
-  "io/smallrye/config#smallrye-config-common/3.13.4": {
-   "jar": "sha256-/T+28GCdLLldJhGZEhZfiQNhIDkv95yr4Lwkzbes2lE=",
-   "pom": "sha256-ri+qhPtc37XPeMq5BL7OtXC+zV6cZrno743VPOq7fL4="
+  "io/smallrye/config#smallrye-config-common/3.16.0": {
+   "jar": "sha256-Eyh9/TnHFJSDZW6yPkG5UXxhDooAKDxwdNeI0CUzH5I=",
+   "pom": "sha256-3vU4mOfQVHnGf7gkshKe+t8lyhDhsxdj7KnQAcjnm8I="
   },
-  "io/smallrye/config#smallrye-config-core/3.13.4": {
-   "jar": "sha256-sqxThIRLrnmLQMVwV/Ex63J1T7aDZvsJK9pdkT7ko1s=",
-   "pom": "sha256-WM2maEKhpej+6b1VbAsRFu2IOJlbvATOOpwTPiKQdrQ="
+  "io/smallrye/config#smallrye-config-core/3.16.0": {
+   "jar": "sha256-Hosb62zHrASMtW/aJ6bDdCodl+csmeTrJJjS3RUtPFE=",
+   "pom": "sha256-2hk5v/wB695DTweXJp9z6ktF25ZNAKMagTJuYqmYGIs="
   },
-  "io/smallrye/config#smallrye-config-parent/3.13.4": {
-   "pom": "sha256-O/t/MY3foMxv7MzAXEEYzA86wXVbDQRacvnfYb06AGc="
+  "io/smallrye/config#smallrye-config-parent/3.16.0": {
+   "pom": "sha256-BIuU9dapwioETh87oBpztZnhdnIqM0r5qqN6sYZG/wA="
   },
-  "io/smallrye/config#smallrye-config/3.13.4": {
-   "jar": "sha256-yo1vsLAg2HS3B/LEoT1kktYup//6lf4DwED1U/d5mPQ=",
-   "pom": "sha256-Ps7R2beSYvTpJIKLdp0T9bBzmDyR56XPLxpMBT66/Nw="
+  "io/smallrye/config#smallrye-config/3.16.0": {
+   "jar": "sha256-cFJOeG5pGvf4jPxeQPUon1+jC495yXnfDKTxCwPYJrQ=",
+   "pom": "sha256-MzxLNhSshxX/odlyeTlMJ4uP51twLBioFOILfqqfnNc="
   },
-  "io/smallrye/reactive#mutiny-bom/2.9.5": {
-   "pom": "sha256-fXWvERRq4a5zlsXsV2GOaue600OsxjqPJ6f26yd7yZA="
+  "io/smallrye/reactive#mutiny-bom/3.1.1": {
+   "pom": "sha256-QxCHo874S3yOBcauBUw6dgEzYYScy97Q+NHvkmXTzs4="
   },
-  "io/smallrye/reactive#mutiny-project/2.9.5": {
-   "pom": "sha256-7d/eBJRqr5SzYVp4D+fNSxg9xAf9NB+fAD2zjxzYfqE="
+  "io/smallrye/reactive#mutiny-project/3.1.1": {
+   "pom": "sha256-hkRduiUrQXQkkZWYH0gfuusFgyJ/pMRJCY+oSFGMBXQ="
   },
-  "io/smallrye/reactive#mutiny-smallrye-context-propagation/2.9.5": {
-   "jar": "sha256-cxHvP49PQO/RuMKr/oecwoeojLahwz66bIGetDLLP+k=",
-   "pom": "sha256-f/QMyqIOqZ2jTbAKmH6RPRnICX2El3WtMeQxOMuMjZc="
+  "io/smallrye/reactive#mutiny-smallrye-context-propagation/3.1.1": {
+   "jar": "sha256-b/kVxljo8UvdWUJeaXwr88fkCaCfnraERq8yFX9RUuE=",
+   "pom": "sha256-iMHdbBf+kWeykDvgX8NBoxk9EMMxsDP9BrIN3KKzbNk="
   },
-  "io/smallrye/reactive#mutiny/2.9.5": {
-   "jar": "sha256-fj0axgFs+xUm2OSav0i7cr91IwXmzX9WCfnT914EvZA=",
-   "pom": "sha256-cFbpIIxnrcli7KWljCsj7jk4tHMSHu6ZUbkMyaM0DQs="
+  "io/smallrye/reactive#mutiny/3.1.1": {
+   "jar": "sha256-z47ORADh6LBWVqKLqO9ZA4FHxVOd3Ek+PDAWp27iqLg=",
+   "pom": "sha256-fPc74Rf17hMTJAzM9fYGQ1vZ3HWtskgKzXXIdrUDdIo="
   },
-  "io/smallrye/reactive#smallrye-mutiny-vertx-bindings-projects/3.19.2": {
-   "pom": "sha256-CzmbH+pkPCpnDicjtlehqh10I7oKsj/FSS2Y86yyzow="
+  "io/smallrye/reactive#smallrye-mutiny-vertx-bindings-projects/3.21.6": {
+   "pom": "sha256-WNofYxLBDCvWPlsqFvIvs0LjIT4dIIuHE3+yUMXAI3M="
   },
-  "io/smallrye/reactive#smallrye-mutiny-vertx-core/3.19.2": {
-   "jar": "sha256-qcfKgb1b20YNpCzEk9JWBJ3BVEKqKB7z+pZ66IrF5Dk=",
-   "pom": "sha256-PIT7fs/5TJOmACHVYXqDzKS2b4q7X8uS7WVKHDXi6RM="
+  "io/smallrye/reactive#smallrye-mutiny-vertx-core/3.21.6": {
+   "jar": "sha256-CFMvEzs5jg+oPwmwIJLuBlyOYVsfH1cdm6rzIS82Co0=",
+   "pom": "sha256-T9b5BOz4aSv8WdbJvSFBhGbK0odEXzEQPREqa08VEBA="
   },
-  "io/smallrye/reactive#smallrye-mutiny-vertx-runtime/3.19.2": {
-   "jar": "sha256-tje5sU0FQ20qNhx9uv/lLg7tZoBavJkhwb5Tj8uXX5U=",
-   "pom": "sha256-QiNzICjfVvzW8IWKpJ+gCp2HT8MzpjgsYaS5YKOQjRo="
+  "io/smallrye/reactive#smallrye-mutiny-vertx-runtime/3.21.6": {
+   "jar": "sha256-7IL0K7eMHekEngGCbygjdxo0qrEVtNWrxCn8y4+FcE4=",
+   "pom": "sha256-UXuz9LKxxs0rIZ1lC+5d0JSGCAyxStq4AIOkxcxH6MA="
   },
-  "io/smallrye/reactive#vertx-mutiny-clients/3.19.2": {
-   "pom": "sha256-e9l/JtUJFNpDZVvmrytUYm/od6HyKd1uoCph+t69EEo="
+  "io/smallrye/reactive#vertx-mutiny-clients/3.21.6": {
+   "pom": "sha256-Td01Nsi0bTdnICiTK2Wq6nJSr1E7bXf1WQq4ugZHZyk="
   },
-  "io/smallrye/reactive#vertx-mutiny-generator/3.19.2": {
-   "jar": "sha256-WVckM8inxyrm31HfR9Atpo1CyEnf9RMZ2CEOL+gf1lc=",
-   "pom": "sha256-JoZP6CzDJMcnyKZ0NJMSUPKBBDf/7Nf3KPMPS9KuLVc="
+  "io/smallrye/reactive#vertx-mutiny-generator/3.21.6": {
+   "jar": "sha256-hKWij62mh8ub2ewxA74f7Q9EcHC59Fd5aAiaEXQaMPY=",
+   "pom": "sha256-WnUF0ER2GpsHPPmzq1wM2yVYvKyOKN+jm+fKVUDIQNQ="
   },
-  "io/smallrye/testing#smallrye-testing-bom/2.3.1": {
-   "pom": "sha256-PXfwZzfjRWwgi9zmKzccfsRYz2+9vJgWQIPkiFC4Mf4="
+  "io/smallrye/testing#smallrye-testing-bom/2.5.0": {
+   "pom": "sha256-b6oWbMjL1agwg7dCKEbRuTwR7s2imzRRrRsLCc0wK9Y="
   },
-  "io/smallrye/testing#smallrye-testing-parent/2.3.1": {
-   "pom": "sha256-vxksWNysCIzuwC3riPu+eC7iNx4N8hZh6lXPR4kZNdE="
+  "io/smallrye/testing#smallrye-testing-parent/2.5.0": {
+   "pom": "sha256-3KjCkfk2r4wQJ2GKcnx0uIhIc/6/pT8NuOnXDyWf/4k="
   },
-  "io/vertx#vertx-codegen/4.5.16": {
-   "jar": "sha256-wudmVKG/xxEBG9dDXEhWWGNdEsC06uxBNoSEmczCn1Q=",
-   "pom": "sha256-/cs+rzdQDBvFRtu1tV8ScKlGlkio6RfV+M1kyAfnLmM="
+  "io/vertx#vertx-codegen/4.5.26": {
+   "jar": "sha256-0ZscADP9xxFL4E7bmHfJ34ozaLL/JhAZEnnRt59/fCc=",
+   "pom": "sha256-5zzRMuErYkS8H61A2LRKCcurEdOISOQmZtiMOba8kN0="
   },
-  "io/vertx#vertx-core/4.5.21": {
-   "pom": "sha256-AIylD5wQ4cMOKU0Yv+2Y7/CGiZwLS/n32Ns3RUBKbz0="
+  "io/vertx#vertx-core/4.5.24": {
+   "pom": "sha256-PjnCnYtMqiGX518h2y0liTlLPYQZW93PKmM8hX0/YmA="
   },
-  "io/vertx#vertx-core/4.5.22": {
-   "jar": "sha256-bB9vFYrSFHY7EV7v7KFS5hl8UJeVN5bj4GCJpfxmx3Y=",
-   "pom": "sha256-wsD6yOTRZH8l6qULgpsrBnuZOuUgBZHbuQLdRdX3ij4="
+  "io/vertx#vertx-core/4.5.28": {
+   "jar": "sha256-j2l51nYxN/yngv2VLGf8z87hx0L8dCGG+gwi16iatN8=",
+   "pom": "sha256-oBRZIU+O1Tncxi/FlfmXU5PtBbb+XTZKhocBoAj42b0="
   },
-  "io/vertx#vertx-dependencies/4.5.16": {
-   "pom": "sha256-tMhz4Q689VFGlzc5mGbEQl5jxFF49oUIcjZfh+4CaDs="
+  "io/vertx#vertx-dependencies/4.5.24": {
+   "pom": "sha256-DPZR86KJWr+qMs5EbCDd6n+GT+E1m8Wpd7mZnK+vtc0="
   },
-  "io/vertx#vertx-dependencies/4.5.21": {
-   "pom": "sha256-RoNO1Vlj5RBbGeXMUF8j3MIvQpoVPxfpCAxSrIJi34s="
+  "io/vertx#vertx-dependencies/4.5.26": {
+   "pom": "sha256-WyKBb3sntMO36BaX9YPWv52J7emUrsrTYfTxkBnxqHo="
   },
-  "io/vertx#vertx-dependencies/4.5.22": {
-   "pom": "sha256-U+GlkteyIh9ohiOVtLbaA/DBgAt+tRusu12VKc2UIMw="
+  "io/vertx#vertx-dependencies/4.5.28": {
+   "pom": "sha256-igWUZnXLZHINsvR6zuQW0xIiMf/mKIY7YRHRWG4e06k="
   },
   "io/vertx#vertx-ext-parent/42": {
    "pom": "sha256-VPvxEeodETa2f+Y4RC3Eezw7ecBZgtdJbcMSpeYtyQc="
@@ -866,27 +964,27 @@
   "io/vertx#vertx-ext/42": {
    "pom": "sha256-MNosN+ZU8G39XLc2XbuXawmGgNc4PtcVnmP5Ysbvoro="
   },
-  "io/vertx#vertx-grpc-aggregator/4.5.22": {
-   "pom": "sha256-R3D3MtyQl5KPEOsJIdjPXBovmTGzFQkGo6nWGWQeaRk="
+  "io/vertx#vertx-grpc-aggregator/4.5.28": {
+   "pom": "sha256-gzODdv2K3e58R+QBZCXNdtaOuo1pzdMt6/hebhpEPvg="
   },
-  "io/vertx#vertx-grpc-client/4.5.22": {
-   "jar": "sha256-nvyN30Badsh/HgJjO+lzUrrPHlk4FKDLJwdkRvMO6Zo=",
-   "pom": "sha256-Ih+tXAnSuv0wB3oRM3J7YkWbzlqROggkJ2TCznixp4o="
+  "io/vertx#vertx-grpc-client/4.5.28": {
+   "jar": "sha256-/fH+Bs8tL/8R0Omfgs1AlvzPc1B6RbmPsA/97gzEYEE=",
+   "pom": "sha256-qeLLMxHqKrl2eJ+FyFKgSdb1TkiVYmW+NSh+BxNgTy4="
   },
-  "io/vertx#vertx-grpc-common/4.5.22": {
-   "jar": "sha256-zUBB3ryzoL5+4opkYZcImYH2HeIX6q+VZ/O4B+oyqvI=",
-   "pom": "sha256-chScFwdbbWHREqzwqiRPwLtKHVYntJIvFJFO3p+6Nvc="
+  "io/vertx#vertx-grpc-common/4.5.28": {
+   "jar": "sha256-lfk6DDoDrM07SIh6qZZqz7gC66B1Dd38UPMN+2f3m3A=",
+   "pom": "sha256-xtR2A2Y0k8HZgNEG2GxxXAlOg9SYqLFdKjNcXBrN68M="
   },
-  "io/vertx#vertx-grpc-parent/4.5.22": {
-   "pom": "sha256-xIu0mGuT2E7ar4505VDYd5KNFXrARSr5PkuBa4uUKSY="
+  "io/vertx#vertx-grpc-parent/4.5.28": {
+   "pom": "sha256-xiCCLdXTawPokyYyCsiXnZNHdXui1ANobv0FuToPfyU="
   },
-  "io/vertx#vertx-grpc-server/4.5.22": {
-   "jar": "sha256-GOFss0HeqpRDfvngfGW/qJQ1v279hws/Xso8bm6k+Vo=",
-   "pom": "sha256-0+m3LUk/WvdU8TdqUFaOvqfJqT2w8q4YwWdmfZYX8hw="
+  "io/vertx#vertx-grpc-server/4.5.28": {
+   "jar": "sha256-qTBgrdUnxfx/3+AVcaDk74XSh6gV2PLP4wuhmHTNdag=",
+   "pom": "sha256-49p6fW0q23T4eJIUBzNtHl9uTGErzV66sy/psGwhvOU="
   },
-  "io/vertx#vertx-grpc/4.5.22": {
-   "jar": "sha256-CABnjN9H+ajYOzq7Z3H0d4/Eyn3+qi2LsKkxuy0SOQ0=",
-   "pom": "sha256-nOrng6qgdfJsb+hMkh7f/pZ1CGtI8HeyustVaB6faYc="
+  "io/vertx#vertx-grpc/4.5.28": {
+   "jar": "sha256-YlQ1nNruFbLkNWqmP5qzrU0ffKuTvGUAeikEeyF0rBI=",
+   "pom": "sha256-LblHg8hFMTXTBI5fvN1qIevRYyZfD64N0JZ8blTRPmI="
   },
   "io/vertx#vertx-parent/22": {
    "pom": "sha256-0RFbFBZdLwS0RoW7RJhQ3l9Yd3EGWjGJWK/Iwvv9hv0="
@@ -894,9 +992,9 @@
   "jakarta/activation#jakarta.activation-api/2.1.1": {
    "pom": "sha256-aTJZ+O/tqXSHm/MFz3HPELZUjYxvZ6ufNYyWrUfnygA="
   },
-  "jakarta/activation#jakarta.activation-api/2.1.3": {
-   "jar": "sha256-AbF21xihaSY+eCkGkfxHmXcYa8xrMzSHMlCE1lhvRic=",
-   "pom": "sha256-slSZQMF7aGWjT2E1t3Iu2Mv+9tC2wNs3LDDwNGvIzVg="
+  "jakarta/activation#jakarta.activation-api/2.1.4": {
+   "jar": "sha256-ydtSEAzmyKrJXMOQdflXINLlYbEfgFG4HBIa1O/9cAQ=",
+   "pom": "sha256-dXeXDcCfETGkpCdp4Xce0GLwjSL0DaMEH/PhbVsv3qg="
   },
   "jakarta/annotation#jakarta.annotation-api/3.0.0": {
    "jar": "sha256-sB9VVSKEz7FJQR5k6rynXpQtJtLheGsykUJQ5DMK+qI=",
@@ -932,18 +1030,14 @@
   "jakarta/mail#jakarta.mail-api/2.1.1": {
    "pom": "sha256-LApZ7RKeEs7aDkiIohPfsaBthZGa/OzAzBwKPUNqIqA="
   },
-  "jakarta/mail#jakarta.mail-api/2.1.3": {
-   "jar": "sha256-gFG1jXX5gvmluWOzdlQm6CSypkhl7wrxcgXkVbmNsFw=",
-   "pom": "sha256-/r52PsEKgXMh7LFdqGyx+8mVx+NS4cET8P01fku1eYA="
+  "jakarta/mail#jakarta.mail-api/2.1.5": {
+   "jar": "sha256-qkk3U6y3qMRbqPTJzxIwp04gI3BW3Vtci8hsWD6M+g4=",
+   "pom": "sha256-8DvLWbt34aAJnIkGPZ0JprtNUNVpl6TV7hv1jjhk70M="
   },
   "jakarta/transaction#jakarta.transaction-api/2.0.1": {
    "jar": "sha256-UMCnx2DBOubAQqzxgrKPAEdBPblbRjb7iHm8/6tbqHU=",
    "pom": "sha256-X+NJmBwVb7viY4jVmUn9rBa7jXh57mGzTEnHtc4PLyM="
   },
-  "jakarta/validation#jakarta.validation-api/3.1.1": {
-   "jar": "sha256-Y84AFWOIw2XzrBvnH8+vEUaC/AxFICC1325+wjbhQqs=",
-   "pom": "sha256-qxnpAKv5Awo3+DI+Ws66WNQK+I47UqBYuOA95II1ync="
-  },
   "jakarta/ws/rs#all/3.1.0": {
    "pom": "sha256-1P3UF4DgZarNWsCZzQSQFxk3zFEi3CyO8biKh7PJQkw="
   },
@@ -1007,28 +1101,19 @@
    "module": "sha256-4IAoExN1s1fR0oc06aT7QhbahLJAZByz7358fWKCI/w=",
    "pom": "sha256-MjVQgdEJCVw9XTdNWkO09MG3XVSemD71ByPidy5TAqA="
   },
-  "org/checkerframework#checker-qual/3.43.0": {
-   "jar": "sha256-P7wumPBYVMPfFt+auqlVuRsVs+ysM2IyCO1kJGQO8PY=",
-   "module": "sha256-+BYzJyRauGJVMpSMcqkwVIzZfzTWw/6GD6auxaNNebQ=",
-   "pom": "sha256-kxO/U7Pv2KrKJm7qi5bjB5drZcCxZRDMbwIxn7rr7UM="
-  },
-  "org/crac#crac/1.5.0": {
-   "jar": "sha256-9EJuFkHI8PovAlpM18QMKFq68mWTDmcXrfyu8D0DSFA=",
-   "pom": "sha256-mW3NvEpNuqYmZ6d9nSoMlH7SeUpGuX5iG6nZpG4oxQ8="
-  },
-  "org/eclipse/angus#all/2.0.4": {
-   "pom": "sha256-/M1yMQnFQB6VNOZYBCnxNj/1yEa0sWkThqbx9zdcoQw="
+  "org/eclipse/angus#all/2.0.5": {
+   "pom": "sha256-Yk3ST3oU8IDdCEbK5mINoRb+JUv+snBK0uDxldqNbag="
   },
-  "org/eclipse/angus#angus-activation-project/2.0.2": {
-   "pom": "sha256-r5GIoQy4qk61/+bTkfHuIVnx6kp/2JDuaYYj5vN52PY="
+  "org/eclipse/angus#angus-activation-project/2.0.3": {
+   "pom": "sha256-00lnOGg3iZZGKSpFGj7PHk79EmLCkbN9FeENPZDsK80="
   },
-  "org/eclipse/angus#angus-activation/2.0.2": {
-   "jar": "sha256-bdO8/8IrzoOwc3ag4uCU5JZKMZXUEY+0PjgO81Q2zB4=",
-   "pom": "sha256-deViGn3IWMmW7nDGtNiE2QHRh4Ns5sZxIMr5VH5vxXE="
+  "org/eclipse/angus#angus-activation/2.0.3": {
+   "jar": "sha256-pr01xTjPkP/5Qa1iWMQMCPygtcnD9TbGVxFPJ84FJ6c=",
+   "pom": "sha256-NcnhYgmychJhNU6K6pcWJmSK2dQgHSIb2WkB2QA3LaA="
   },
-  "org/eclipse/angus#angus-mail/2.0.4": {
-   "jar": "sha256-hzAYZVhLrZFwZis+7vA1Cqr+pFIkg+OOVK6H3D3z6Vg=",
-   "pom": "sha256-hQ9aU/bgvIyFxRwmuDzkvVGEsbmC3zTRMfYIRO2T6zg="
+  "org/eclipse/angus#angus-mail/2.0.5": {
+   "jar": "sha256-tNjDDTX0Vd72x6Bf5ZWh5i6iuAysPv7B6cz0EYsjFoo=",
+   "pom": "sha256-svt2qeqAezVbj/pjTehK3vrC8nnPYNWMtZxqbBFMVa8="
   },
   "org/eclipse/ee4j#project/1.0.6": {
    "pom": "sha256-Tn2DKdjafc8wd52CQkG+FF8nEIky9aWiTrkHZ3vI1y0="
@@ -1042,18 +1127,15 @@
   "org/eclipse/ee4j#project/1.0.9": {
    "pom": "sha256-glN5k0oc8pJJ80ny0Yra95p7LLLb4jFRiXTh7nCUHBc="
   },
-  "org/eclipse/microprofile#microprofile-parent/2.11": {
-   "pom": "sha256-Bh21mPB4vltnvh3qVKmYZPqaa6zH1AvPtWrArdpDdVc="
+  "org/eclipse/microprofile#microprofile-parent/2.12": {
+   "pom": "sha256-v8ARg+k7sRppixmd8+9OZb8ukjaHBiDILa/QQWLAXdU="
   },
-  "org/eclipse/microprofile#microprofile-parent/2.8": {
-   "pom": "sha256-Jp6jTEQci09GlvduyeDGaE10K/13dicT+6ix5E2BI6k="
+  "org/eclipse/microprofile/config#microprofile-config-api/3.1.1-RC1": {
+   "jar": "sha256-aRPf6OGlZyk4JdmWCyPTuRl/JjHGMeZHfr8zYXEW8Fs=",
+   "pom": "sha256-jxlQDufpqlrziJvivKX1OdBkCLAGdM2s7cQjw02FVLY="
   },
-  "org/eclipse/microprofile/config#microprofile-config-api/3.1": {
-   "jar": "sha256-3uJ3+B4e3+r9XkNYlEHs30NFAP5KMdA150uObY57/ZE=",
-   "pom": "sha256-GAJTRl9lUPjhlVSHJVZ5ZuUyS6NDkNGShL1V7tl+aWk="
-  },
-  "org/eclipse/microprofile/config#microprofile-config-parent/3.1": {
-   "pom": "sha256-ywzs7U528l0aYMvNPGfM9eOQKPYCTpM17fX6oPL2vhI="
+  "org/eclipse/microprofile/config#microprofile-config-parent/3.1.1-RC1": {
+   "pom": "sha256-jO9zWh/FYP5m0EO+jCGqDJNScdyR1QgxIB/Vkvzcm+s="
   },
   "org/eclipse/microprofile/context-propagation#microprofile-context-propagation-api/1.3": {
    "jar": "sha256-aczARIfod3nUlwqlDGc8w0qd8IDBwOjY6rLotG+CXPQ=",
@@ -1062,107 +1144,84 @@
   "org/eclipse/microprofile/context-propagation#microprofile-context-propagation-parent/1.3": {
    "pom": "sha256-tIsfWNtYIsWs6EQcbAymZoHUsETBbbXLDsrxMUtGeLQ="
   },
-  "org/eclipse/microprofile/openapi#microprofile-openapi-api/4.0.2": {
-   "jar": "sha256-xvypkT1+y964AdXmyTWYghn2Sg64sX4jQ36g4B56EKk=",
-   "pom": "sha256-pHgztxGIuIUZs0nPLC2LTiaKn78OhbwsC0+D7VFpcwo="
-  },
-  "org/eclipse/microprofile/openapi#microprofile-openapi-parent/4.0.2": {
-   "pom": "sha256-xZ/HxL1loTq28ogYDbDT5M1n2+sINSNpqn4wu7dsKus="
-  },
-  "org/eclipse/parsson#parsson/1.1.6": {
-   "jar": "sha256-f4gAdNCe+vG3RDv9n5m1KZgTkuhFrZctu2kXNEuxOBU=",
-   "pom": "sha256-DZz9FQTUuOs3gmXoY4M5nPEJuYMtCQvI0OzOMiOIs9M="
-  },
-  "org/eclipse/parsson#project/1.1.6": {
-   "pom": "sha256-LuAauaenRjgO5vpjnCrxvJixnc/WCmWZZUu7uS/tftA="
-  },
-  "org/hibernate/validator#hibernate-validator/9.0.1.Final": {
-   "jar": "sha256-JfQBGPpMUPhSLQkNJdUtWjiVOwzNElCDXwUue9MWTOA=",
-   "pom": "sha256-5w3BopQp/dTgh1E+tk70V1IMrwpRqxFFw7ilN8hC6gw="
-  },
-  "org/infinispan#infinispan-bom/15.0.19.Final": {
-   "pom": "sha256-EORmwd1rdMnBh9B5ZpN25naQJrlCWTpKu10NQ9W4XY8="
+  "org/eclipse/microprofile/openapi#microprofile-openapi-api/4.1.1": {
+   "jar": "sha256-HjM/W9IGJF56TQo91fK6sYIPw7lQt36WAI/Nt7d9kVA=",
+   "pom": "sha256-u8YKE3fWSUVdFZ+VaPY2yXTpnOL8NPeQUPa3BtQovLE="
   },
-  "org/infinispan#infinispan-build-configuration-parent/15.0.19.Final": {
-   "pom": "sha256-3jSEoQYRh1Y+i9Jj4xFRWs3i/Ie4GgrxZJ5s/TCsjJA="
+  "org/eclipse/microprofile/openapi#microprofile-openapi-parent/4.1.1": {
+   "pom": "sha256-6hsXRjWS1sxBGn/R1hakC0Td/8e+LZcunb28NxacT1M="
   },
-  "org/infinispan#infinispan-commons-parent/15.0.19.Final": {
-   "pom": "sha256-luIdP8U1wVS//6cWlsrHprgsUGVAqM3CA3QXqIAc0OI="
+  "org/eclipse/parsson#parsson/1.1.7": {
+   "jar": "sha256-wh2wGPisbPeYk/Gvd/HNM3k3vRKub6PUsQ9aAIGe5Ww=",
+   "pom": "sha256-rrQE5/DBSnbsyLpuIezZL4D3wQQCpEb/XZwx1Q8I4tM="
   },
-  "org/infinispan#infinispan-commons/15.0.19.Final": {
-   "jar": "sha256-lnV1+9JTNIcr1J2hIA8sizIwXh68z3EJUhk30PRo920=",
-   "pom": "sha256-sJb5V+rLRJc1umczXOCq+0OvTm2ZNvN3VHPw6sBOlRI="
+  "org/eclipse/parsson#project/1.1.7": {
+   "pom": "sha256-r171oT3deNwLoRUh3IOhKkVytRPILxAbsxDxGGxccU0="
   },
-  "org/infinispan#infinispan-parent/15.0.19.Final": {
-   "pom": "sha256-jmzA2m9nq4OgTPxDgVmhqKYYpzrxGAMT894ueE5F2f4="
+  "org/hibernate/search#hibernate-search-bom/8.1.2.Final": {
+   "pom": "sha256-3hHszt2VEBp0E176KYUH6VPAGEqOFRu9M7O8weYLFog="
   },
-  "org/infinispan/protostream#parent/5.0.14.Final": {
-   "pom": "sha256-dd31FbFXy5YxbUl5TptinotZ9s+rTRpOmXtXRerEpBE="
+  "org/infinispan#infinispan-bom/16.0.12": {
+   "pom": "sha256-EWStTgMne2mGMtCNX4vaM5a5SmnyPoD3UOREwVaRV7Y="
   },
-  "org/infinispan/protostream#protostream-processor/5.0.14.Final": {
-   "jar": "sha256-7YnsbRu2iKEmyYr+OmguOw4JVVfWye1iaWvs2rTDX5M=",
-   "pom": "sha256-DfassHZwHm5xRbfsowFX6442zcQK0q2FGflf2ZlQYPU="
+  "org/infinispan#infinispan-build-configuration-parent/16.0.12": {
+   "pom": "sha256-B3zKiNocIpI4pvCOk/RZ5bv89DMbGylya+vVvRUomEg="
   },
-  "org/infinispan/protostream#protostream-types/5.0.14.Final": {
-   "jar": "sha256-Ff7P3AVs+AMw2yTAUge1e5mpKsiXHx9wmEkfvRXfOd0=",
-   "pom": "sha256-uFRu3De9CldOIkryjf2NtLkAasbheD0zTxBMsmbQGpI="
+  "org/infinispan#infinispan-commons-parent/16.0.12": {
+   "pom": "sha256-BECAJ+8Y0H0wYkwoE+1KnRU568gS+Ug3HkpIQWvctQM="
   },
-  "org/infinispan/protostream#protostream/5.0.14.Final": {
-   "jar": "sha256-dcDm6an7B8faP85awaUBIqjAqcg8wDnYjHjAfyf9MRg=",
-   "pom": "sha256-Qd4D8E1bo2CzRxCoAWjT3uZnuldNChSG8PO+/bZy6Rk="
+  "org/infinispan#infinispan-commons/16.0.12": {
+   "jar": "sha256-TcCxIdUcgQPXC4VXJtn61lWeYHOYvQxlmMIvZbAC/CE=",
+   "pom": "sha256-d1eQgeglX1KXZZ7a5HmM2mYTX7Eerqs1FMKMio7BzoQ="
   },
-  "org/jboss#jboss-parent/18": {
-   "pom": "sha256-cHWFSAOI9dIE/KZTz7/KCIVx61HCW70VLoXwfhg3tuQ="
+  "org/infinispan#infinispan-parent/16.0.12": {
+   "pom": "sha256-Z6KiIWFNY8C72oAc4Ul1rG5kO++BphUpUQRgVDLYl5E="
   },
-  "org/jboss#jboss-parent/39": {
-   "pom": "sha256-BN/wdaAAlLYwYa9AfSgW2c3mZ5WsrjdqBUvf6Lox5mQ="
+  "org/infinispan/protostream#parent/6.0.7": {
+   "pom": "sha256-j0W5rmIS9OJhnPWscpj5Zu6GefXAM9TTRJ2uOB43Y5A="
   },
-  "org/jboss#jboss-parent/42": {
-   "pom": "sha256-5BJ27+NQkFTLpBl7PWNgxR3Ve8ZA3eSM832vqkWgnDs="
+  "org/infinispan/protostream#protostream-types/6.0.7": {
+   "jar": "sha256-4Fzv/0dLWXludl9y9HpZ+8m7Jcke87gFHrJiCmGpxzE=",
+   "pom": "sha256-zgALmlvqsxmkA0c4sX8zIJ2zgJwHSV6MYmP4Jn5ypUA="
   },
-  "org/jboss#jboss-parent/43": {
-   "pom": "sha256-PDredvuIOs25qKAzVdHfQGb/ucjHjwmyGenA/Co/Qxc="
+  "org/infinispan/protostream#protostream/6.0.7": {
+   "jar": "sha256-+mMPl3Kb0yGx/rRXs79a2Tjf4yvvEJUBD/xR7oEM5LY=",
+   "pom": "sha256-zzbdHhtA61bWR1fy0noo38F7Kj+qomt3ZfFo8S8s3QI="
   },
   "org/jboss#jboss-parent/44": {
    "pom": "sha256-zsr9kUYWSkIoy76TFkCzmGAmwC2D+U7fFrZJNPe2rcc="
   },
-  "org/jboss#jboss-parent/47": {
-   "pom": "sha256-B0S14LJQm3uhe4W1r1RoCOovH4Oydl/R2MMztyzQW+Y="
+  "org/jboss#jboss-parent/51": {
+   "pom": "sha256-Lh91oQ4VgfMvj/1mKRQU5ZkMfJZruwedu1IVGEmpzM4="
   },
-  "org/jboss#jboss-parent/48": {
-   "pom": "sha256-CO+EDZkz+WMjFsnLGysaql2oZynZSE5ZdQnRh43iv5s="
+  "org/jboss#jboss-parent/52": {
+   "pom": "sha256-BhW0KeOiGg1r2SXQnt4pN4kgNCcrTNBLuathfVfnK0I="
   },
-  "org/jboss#jboss-parent/49": {
-   "pom": "sha256-LomePziWPgSk3fGSpaQFY6cAnEjYVjBAaHTMwVzbBpg="
+  "org/jboss/logging#commons-logging-jboss-logging/2.0.0.Final": {
+   "jar": "sha256-zkCIgJx1EiKMs0tUaGIj3sRVMrlzZqNoMPgpJrWKTGw=",
+   "pom": "sha256-ux+rx67e1f70/GfdVrc+qnqhvOJix/APWRywACkm5Bg="
   },
-  "org/jboss/logging#commons-logging-jboss-logging/1.0.0.Final": {
-   "jar": "sha256-8SF2Jj6iX054u0+ks20zWilzjd5qgSPhttqJplXRUP8=",
-   "pom": "sha256-WNsZt6ci9K+a5CHQh0xaCkpCt/0VqO0m2FmnM1du5cw="
+  "org/jboss/logging#jboss-logging/3.6.2.Final": {
+   "pom": "sha256-N3C1wQ/QiQBVVTq+mzf8niXgrn9VaxNEKbNCR7oaJAk="
   },
-  "org/jboss/logging#jboss-logging/3.6.1.Final": {
-   "jar": "sha256-XgiksJLchbM38JEKdAVx2HIM+lZfq9iAqMr5SmV8pBY=",
-   "pom": "sha256-J82Iq45ZRrinqpJkTrNzLjW+KBQ5qwevcfiYRT7nVA0="
+  "org/jboss/logging#jboss-logging/3.6.3.Final": {
+   "jar": "sha256-fBLuV1UI+B4isduTNLlp0OxU7w/R3Lok7qsaRCNfw2Y=",
+   "pom": "sha256-5nNJBoOzUreehcIt8Ts5bks55fJc/vnBueg17RI8DKQ="
   },
-  "org/jboss/logging#logging-parent/1.0.0.Final": {
-   "pom": "sha256-42K+6+hUVCL6KGhAVGvIRqaeyo7NY+VKMkywhPqvyNY="
-  },
-  "org/jboss/logging#logging-parent/1.0.3.Final": {
-   "pom": "sha256-mXLIlHSc2jVXZiF9Q97XAJse6ybgMBwwkUotslPdaFs="
-  },
-  "org/jboss/logmanager#jboss-logmanager/3.1.2.Final": {
-   "jar": "sha256-wefeaCpIcajk7vsmra8PzGPNCRNUPFCqa39G+l7BUf4=",
-   "pom": "sha256-W8Fhlm6f+EcDJamlXR0bT3zhyp9b6CsrfG90toW+mxI="
+  "org/jboss/logmanager#jboss-logmanager/3.2.1.Final": {
+   "jar": "sha256-nlqqX0yolTpkfNSNuh0MF42umGZi7TEKPdlAXGv3Joc=",
+   "pom": "sha256-+Z3E7QQE0ERNXDfxLyzZj7iy9FaN6JSayxSGO+mT/Xc="
   },
   "org/jboss/shrinkwrap#shrinkwrap-bom/1.2.6": {
    "pom": "sha256-HArIAaoxJb3l6IFrqHijJDJZw5bS845nbihSqcxVADY="
   },
-  "org/jboss/slf4j#slf4j-jboss-logmanager/2.0.0.Final": {
-   "jar": "sha256-J3iFEEtyeiE+94S6sxSZ0jIhB03tKLBIJ+gJ0vVIlpM=",
-   "pom": "sha256-U01FZKb8jAJlTHQ3X9lK7G4rg5C1mlTHfyKC5EjpOFo="
+  "org/jboss/slf4j#slf4j-jboss-logmanager/2.0.2.Final": {
+   "jar": "sha256-ukaal16dHnnzSouqGgr6iwG72M8IBTfA4ImUdtMduEs=",
+   "pom": "sha256-HOpvrl8FyRjwFlKElZ09+wraiPUeeFWmHwC8l7Dl6HQ="
   },
-  "org/jboss/threads#jboss-threads/3.9.1": {
-   "jar": "sha256-068va5Qurmg/8t59/mhGf41XDLuo2zf+hYl3NJw78qo=",
-   "pom": "sha256-1c6ELJiUVKWGeA4ONoidMglfFdMneG72yIRJ+d743AI="
+  "org/jboss/threads#jboss-threads/3.9.2": {
+   "jar": "sha256-rA/QRGhhIgFBQyZ9NogkWFLKB8bER0MgyRcgYqWvZjQ=",
+   "pom": "sha256-qs5T/VV6Kass8SlBr2LXrSmqObuLGEYDx50sycMe/v0="
   },
   "org/jctools#jctools-core/4.0.5": {
    "jar": "sha256-1l5fOLzQmE4m+HGHaH8fcN1SdAxNXgRvjRBOAatduV8=",
@@ -1171,13 +1230,10 @@
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.10.2": {
    "pom": "sha256-+vDGU45T3cBJmmNmTY52PCFlgLLhjnIsy98bQxpq/iY="
   },
-  "org/junit#junit-bom/5.10.0": {
-   "module": "sha256-6z7mEnYIAQaUqJgFbnQH0RcpYAOrpfXbgB30MLmIf88=",
-   "pom": "sha256-4AbdiJT5/Ht1/DK7Ev5e2L5lZn1bRU+Z4uC4xbuNMLM="
-  },
-  "org/junit#junit-bom/5.10.2": {
-   "module": "sha256-3iOxFLPkEZqP5usXvtWjhSgWaYus5nBxV51tkn67CAo=",
-   "pom": "sha256-Fp3ZBKSw9lIM/+ZYzGIpK/6fPBSpifqSEgckzeQ6mWg="
+  "org/jspecify#jspecify/1.0.0": {
+   "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
+   "module": "sha256-0wfKd6VOGKwe8artTlu+AUvS9J8p4dL4E+R8J4KDGVs=",
+   "pom": "sha256-zauSmjuVIR9D0gkMXi0N/oRllg43i8MrNYQdqzJEM6Y="
   },
   "org/junit#junit-bom/5.10.3": {
    "module": "sha256-qnlAydaDEuOdiaZShaqa9F8U2PQ02FDujZPbalbRZ7s=",
@@ -1187,25 +1243,41 @@
    "module": "sha256-9+2+Z/IgQnCMQQq8VHQI5cR29An1ViNqEXkiEnSi7S0=",
    "pom": "sha256-5nRZ1IgkJKxjdPQNscj0ouiJRrNAugcsgL6TKivkZE0="
   },
-  "org/junit#junit-bom/5.11.3": {
-   "module": "sha256-S/D1PO6nx5D9+9JNujyeBM3FGGQnnuv8V6qkc+vKA4A=",
-   "pom": "sha256-8T3y5Mrx/rzlZ2Z+fDeBAaAzHVPRMk1uLf467Psfd3Q="
-  },
   "org/junit#junit-bom/5.11.4": {
    "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
    "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
   },
+  "org/junit#junit-bom/5.12.1": {
+   "module": "sha256-TdKqnplFecYwRX35lbkZsDVFYzZGNy6q3R0WXQv1jBo=",
+   "pom": "sha256-fIJrxyvt3IF9rZJjAn+QEqD1Wjd9ON+JxCkyolAcK/A="
+  },
   "org/junit#junit-bom/5.13.4": {
    "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
    "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
   },
+  "org/junit#junit-bom/5.14.0": {
+   "module": "sha256-etPdstdOanfWWuiaykXUaMl7+ZFba8UvRJ1nXk5vmzU=",
+   "pom": "sha256-9apHs2ZIPo0fm+8Q5noMZvZq/A8zHJ+WaxMQutYND28="
+  },
+  "org/junit#junit-bom/5.14.1": {
+   "module": "sha256-J4rLEczJmYaUIkOG+W+0lBoi7bQstEbJLg8fMwFLa0g=",
+   "pom": "sha256-AbAd+jZlULQKxXYFSKfXKLYQnRfEUeg4ZNHl4M6GLJQ="
+  },
   "org/junit#junit-bom/5.9.0": {
    "module": "sha256-oFTq9QFrWLvN6GZgREp8DdPiyvhNKhrV/Ey1JZecGbk=",
    "pom": "sha256-2D6H8Wds3kQZHuxc2mkEkjkvJpI7HkmBSMpznf7XUpU="
   },
-  "org/junit#junit-bom/5.9.2": {
-   "module": "sha256-qxN7pajjLJsGa/kSahx23VYUtyS6XAsCVJdyten0zx8=",
-   "pom": "sha256-LtB9ZYRRMfUzaoZHbJpAVrWdC1i5gVqzZ5uw82819wU="
+  "org/junit#junit-bom/6.0.1": {
+   "module": "sha256-xI2Y9e3P2cVeefrLugEB98G6CIY0ib6EqRYrmaGG0cI=",
+   "pom": "sha256-4xXFzLsIchbc4ErnDDK/F2K+KguKQ++B47p4MXpM1cg="
+  },
+  "org/junit#junit-bom/6.0.2": {
+   "module": "sha256-CXdtx1DgfltFk690n/aPkYB/nFTDMHUcn0tPHqZScdY=",
+   "pom": "sha256-w1iXvlPvCDmGw/CRGt53SctCrrQAyZH7ruUeRjn3uak="
+  },
+  "org/junit#junit-bom/6.0.3": {
+   "module": "sha256-KA48NIVfKhPeJBIZN+TPl+S565IG5g+JHk8KHPDnq6E=",
+   "pom": "sha256-plW2pdwA0b68kfsrFcDH6K6snWvc+HlZVQU3DidTAoc="
   },
   "org/junit/jupiter#junit-jupiter-api/5.9.0": {
    "jar": "sha256-PjcLy7HoV/2l8LIDckEW0CsF54j6oeslGIFKzPnPtbE=",
@@ -1237,49 +1309,49 @@
    "module": "sha256-/3Xx1hE/RdWyXyUpUE3tiDmGoBLJtD0hrUI5jknXEGM=",
    "pom": "sha256-G2rN+hUNaWYlIHYAAcaONlhl1o7xMNGZblK5SD7IYWE="
   },
-  "org/keycloak#keycloak-common/26.5.0": {
-   "jar": "sha256-2PK11SgJzuZvI+s03v9MhAU8PZMa8DmLaoldGeeybWA=",
-   "pom": "sha256-4vFpvHt9yXBC2UzAi6lkXABKch6kJGM5qAY+mrI/+YY="
+  "org/keycloak#keycloak-common/26.7.0": {
+   "jar": "sha256-py9lD86TUzx5pVlX7Ij4FYKU5G3XUAn0yXmk6GXSfVc=",
+   "pom": "sha256-VO9FqTE5kS6SMPbLkfejyFHMNLKSxlnPOcDlyKgo6WY="
   },
-  "org/keycloak#keycloak-config-api/26.5.0": {
-   "jar": "sha256-oRDkNFwYkuUix1MJzdB0Y+jvXyRB/lPN+4AfDl5Ae6U=",
-   "pom": "sha256-morv3k+SZkVsBR2iwFVm31DUtAhUunCvjMVDy2VAqWg="
+  "org/keycloak#keycloak-config-api/26.7.0": {
+   "jar": "sha256-HNaB7sSp8CIhzUE9ZgvOtYN6WW3R+pqsdL0RQzXXbOc=",
+   "pom": "sha256-7Py5ukJ87HMnGqozk0vIbv70TkcOYvOZ4EjgTpeGAoE="
   },
-  "org/keycloak#keycloak-core/26.5.0": {
-   "jar": "sha256-1yA3b1qqEu/i24uRbLchwOK51yflDoVeI7cBXdaBwbY=",
-   "pom": "sha256-xmppjrEpuyQI0bTJjsw9wTi9PZN0Yn8v1XSwNtCHXqI="
+  "org/keycloak#keycloak-core/26.7.0": {
+   "jar": "sha256-zwcYIZvJ3UGjmsob9p9oXHCHx3rNF8mPTGITFW+8po4=",
+   "pom": "sha256-55QPrsxsS/wY9tVDviS6G/avmZZwSz/GgRC/aqEoKOs="
   },
-  "org/keycloak#keycloak-model-pom/26.5.0": {
-   "pom": "sha256-DM/HtbmHsna/rnG1Dce8ZWb4atZ/RzMmcqY8GWor7Sc="
+  "org/keycloak#keycloak-model-pom/26.7.0": {
+   "pom": "sha256-szbpRmp6/RP3rId0Hy2qb9qepd8P/MTixHL/apxYy9M="
   },
-  "org/keycloak#keycloak-model-storage-private/26.5.0": {
-   "jar": "sha256-3Wk68aMVEo85/pqRReLyJKSRyMhltmTNtfB+/1qaz+g=",
-   "pom": "sha256-1sFZtmjRNs8kOeJj/empnp2PYJzrunHetaRUxYTzdJU="
+  "org/keycloak#keycloak-model-storage-private/26.7.0": {
+   "jar": "sha256-271dhFRlvREyscV+54UtfTMqsxWPAObWun3/PWuRevM=",
+   "pom": "sha256-qF0txxQnf7Qz+U4Kg0ZIW0pRp4Bxc+TzrVrnmkZouII="
   },
-  "org/keycloak#keycloak-model-storage/26.5.0": {
-   "jar": "sha256-HZ05Oog0lfyvAjQwbndB3g2ziytXqb4DSWK8WwwfbwQ=",
-   "pom": "sha256-iTC+gd270T75QEHzHTUNpfSBJV+VnvACYEguTUsipio="
+  "org/keycloak#keycloak-model-storage/26.7.0": {
+   "jar": "sha256-sRoVgkHN0Iu37J+U7B5LwOQoKEcTZjQ4nqucblnrHxs=",
+   "pom": "sha256-GVHQjWE+v9Se5Mdrt6vHygb+UsLarGgAFvhbZPdKKvw="
   },
-  "org/keycloak#keycloak-parent/26.5.0": {
-   "pom": "sha256-uUAV2DPIwxPbc6dW2EvXFhSdrRdQtYA1Zq1t4Rovwjw="
+  "org/keycloak#keycloak-parent/26.7.0": {
+   "pom": "sha256-mFLBicpZvyE4yAsaAYtT+Md8mQ6v1ab4PdU5qw9EgQ0="
   },
-  "org/keycloak#keycloak-quarkus-parent/26.5.0": {
-   "pom": "sha256-Ho5I8IjxJHJFmET7rE1Hhtv79KcilbaJLPA+DL2Vwrw="
+  "org/keycloak#keycloak-quarkus-parent/26.7.0": {
+   "pom": "sha256-fqcFuVewcqm3UDwG2ex+MGUk/eNUb1n3v0VvixlrYOo="
   },
-  "org/keycloak#keycloak-server-spi-private/26.5.0": {
-   "jar": "sha256-gjQHk70/k84MOYF6Fof9uMuGoispAKdK+j0LKUV0zGc=",
-   "pom": "sha256-ebNAq+2oFRzpgm4mvRLCfacycX1LTSNOWAxIrAme/zo="
+  "org/keycloak#keycloak-server-spi-private/26.7.0": {
+   "jar": "sha256-W8m6F0gwbrozmmOiDWZpCok8cjhHz+bQrCazDZk0948=",
+   "pom": "sha256-nhhRnIDmTbCfT4vSSdN8byYrsX13PzQ5e5dGtuomOuA="
   },
-  "org/keycloak#keycloak-server-spi/26.5.0": {
-   "jar": "sha256-TTuIUF2kSgU270lW3Efk8kut4UK8m2/BpjBCzzeEYLk=",
-   "pom": "sha256-mxto4VbiUf9d1KK5kUSF3VzEn8cCrMCPGhKDDVyJZXs="
+  "org/keycloak#keycloak-server-spi/26.7.0": {
+   "jar": "sha256-/0b11ff1IN1kgwsO7lwg9ewNHRkXCIDIyGvOLVhot3M=",
+   "pom": "sha256-JMLJ1K181/CcJmnJX5sKSIIWzvG4DnIw5GTu7qh9I2s="
   },
-  "org/keycloak#keycloak-services/26.5.0": {
-   "jar": "sha256-klKTfqrMeC/ZoH4+HvWmng6Dxf5zml4zlEU4zpC3Qaw=",
-   "pom": "sha256-Qu6DIJIxfY/tWp5pG7/ytqxzuKZ7Gz3gAVgkjov2NQ0="
+  "org/keycloak#keycloak-services/26.7.0": {
+   "jar": "sha256-BSFp95B6IfTiZnm8pcc2VifbkbBxp6L8ru4AIw5rFBk=",
+   "pom": "sha256-RcObczlPB0WrQEGCJ48o6zLytrM4/MkuC8mKc/7DTZY="
   },
-  "org/mockito#mockito-bom/5.18.0": {
-   "pom": "sha256-BhfEyedxfwt421BQgYuxvvLYvEuzmDQiQfKwoaKruZg="
+  "org/mockito#mockito-bom/5.21.0": {
+   "pom": "sha256-nnTHreXWZeYN+Z1/Ie1LOEVCATAbEszguvioK/kw058="
   },
   "org/opentest4j#opentest4j/1.2.0": {
    "jar": "sha256-WIEt5giY2Xb7ge87YtoFxmBMGP1KJJ9QRCgkefwoavI=",
@@ -1288,9 +1360,9 @@
   "org/ow2#ow2/1.5.1": {
    "pom": "sha256-Mh3bt+5v5PU96mtM1tt0FU1r+kI5HB92OzYbn0hazwU="
   },
-  "org/ow2/asm#asm/9.8": {
-   "jar": "sha256-h26raoPa7K1cpn65/KuwY8l7WuuM8fynqYns3hdSIFE=",
-   "pom": "sha256-wTZ8O7OD12Gef3l+ON91E4hfLu8ErntZCPaCImV7W6o="
+  "org/ow2/asm#asm/9.9.1": {
+   "jar": "sha256-bzgoohXJIAWaXvovtVwjPWxU7FytypnOGxvdEAd8fd0=",
+   "pom": "sha256-rKaN7pui9s2Q/95yjv3H4+v89Z8/Qfv+JI0tAdW4Zq8="
   },
   "org/reactivestreams#reactive-streams/1.0.4": {
    "jar": "sha256-91yll3ibPaxY9hhXuawuEDSmj6Zy2zUFWo+0UJ4yXyg=",
@@ -1312,8 +1384,8 @@
   "org/sonatype/oss#oss-parent/9": {
    "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
   },
-  "org/testcontainers#testcontainers-bom/1.21.3": {
-   "pom": "sha256-LOcXIm0dZ7Wx35cH7ZgCKjZqyJLZ5JbF8Bc/GreKCWU="
+  "org/testcontainers#testcontainers-bom/1.21.4": {
+   "pom": "sha256-EXPBeX/MM6edvj/raXQLPFOAPNLkYB6oCZdL2eHZ1D4="
   },
   "org/twitter4j#twitter4j-core/4.1.2": {
    "jar": "sha256-cmAigcBtl+ksY86EvZPQB2QvoL/4UvY98S/RI7mQsfI=",
@@ -1327,9 +1399,9 @@
   "org/yaml#snakeyaml/2.0": {
    "pom": "sha256-Q8dh+StUnIsI+5kggCU+SfCpg+VE7wZjwfT51o61JhY="
   },
-  "org/yaml#snakeyaml/2.4": {
-   "jar": "sha256-73ea9dKand6MxwzgNB9cb3c14j7f+Whc6qnTU1m3u38=",
-   "pom": "sha256-4VSjIxzWzeaKq/J0/RiWTUmpwaX16e079HHprnvfCOY="
+  "org/yaml#snakeyaml/2.5": {
+   "jar": "sha256-5mgqzxrOd1CO8TZJy/T40J0s9UV722HSX/tqwCM9eN0=",
+   "pom": "sha256-ugGuenRMtS/o7POwI8vDLgzMjGvu+fJt53pHgII5RH0="
   }
  }
 }
