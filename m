From: "Zi Ran" <sdfox05@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] too-cruel-pixel-dungeon: init at 1.0.4
Date: Sun, 09 Nov 2025 04:20:34 +0000
Message-ID: <459963.patch.d4b1414fa1c7@nixpkgs.nixlore.dev>
In-Reply-To: <459963@nixpkgs.nixlore.dev>
References: <459963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459963/commits/d4b1414fa1c71823f5dba2cad2370f7173d030f8
X-GitHub-Login: zirancumin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../too-cruel-pixel-dungeon/default.nix       |  30 +++
 .../too-cruel-pixel-dungeon/deps.json         | 177 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   3 +
 3 files changed, 210 insertions(+)
 create mode 100644 pkgs/by-name/sh/shattered-pixel-dungeon/too-cruel-pixel-dungeon/default.nix
 create mode 100644 pkgs/by-name/sh/shattered-pixel-dungeon/too-cruel-pixel-dungeon/deps.json

diff --git a/pkgs/by-name/sh/shattered-pixel-dungeon/too-cruel-pixel-dungeon/default.nix b/pkgs/by-name/sh/shattered-pixel-dungeon/too-cruel-pixel-dungeon/default.nix
new file mode 100644
index 000000000000..5d7c79767f2f
--- /dev/null
+++ b/pkgs/by-name/sh/shattered-pixel-dungeon/too-cruel-pixel-dungeon/default.nix
@@ -0,0 +1,30 @@
+{
+  callPackage,
+  fetchFromGitHub,
+}:
+
+callPackage ../generic.nix rec {
+  pname = "too-cruel-pixel-dungeon";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "juh9870";
+    repo = "TooCruelPixelDungeon";
+    tag = "v${version}";
+    hash = "sha256-eAUbxt5tAcjM/JBg+Nm4Gjbz9/hFaZTVmX8RwfQ2IMc=";
+  };
+
+  patches = null;
+
+  postPatch = ''
+    sed -i '/MaxPermSize/d' gradle.properties
+  '';
+
+  desktopName = "Too Cruel Pixel Dungeon";
+
+  meta = {
+    homepage = "https://github.com/juh9870/TooCruelPixelDungeon";
+    downloadPage = "https://github.com/juh9870/TooCruelPixelDungeon/releases";
+    description = "Fork of the Shattered Pixel Dungeon roguelike with more cruel challenges";
+  };
+}
diff --git a/pkgs/by-name/sh/shattered-pixel-dungeon/too-cruel-pixel-dungeon/deps.json b/pkgs/by-name/sh/shattered-pixel-dungeon/too-cruel-pixel-dungeon/deps.json
new file mode 100644
index 000000000000..57ca57ed36a4
--- /dev/null
+++ b/pkgs/by-name/sh/shattered-pixel-dungeon/too-cruel-pixel-dungeon/deps.json
@@ -0,0 +1,177 @@
+{
+ "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
+ "!version": 1,
+ "https://repo.maven.apache.org/maven2": {
+  "com/badlogicgames/gdx#gdx-backend-lwjgl3/1.10.0": {
+   "jar": "sha256-d++ydeqgB5DWDTfjfoOywrohsQc+9HWIoNytlE2wQPA=",
+   "pom": "sha256-uMxeWteXeontAQkrkwVjHaMmig33+nOtRB+p+98MMR0="
+  },
+  "com/badlogicgames/gdx#gdx-freetype-platform/1.10.0": {
+   "pom": "sha256-IwJUobNWR3huT995tgEnT1WlvDUHweu5MNQLnYQtHmI="
+  },
+  "com/badlogicgames/gdx#gdx-freetype-platform/1.10.0/natives-desktop": {
+   "jar": "sha256-seXxOGFJ8yzo5P0nArn9cefzkiXnhthi9HJRSw1u7UM="
+  },
+  "com/badlogicgames/gdx#gdx-freetype/1.10.0": {
+   "jar": "sha256-/w9zEsBjV6vsBm1JKWuPZVS0D6HMPla5wgiVdBaWoSU=",
+   "pom": "sha256-U8Gwv4iBQJv5t6rf5NBhZEUbfChBfKhJECjEj36UtHU="
+  },
+  "com/badlogicgames/gdx#gdx-parent/1.10.0": {
+   "pom": "sha256-AYAdm3Dejy2nDDIhir83qOiJLpQBa/LUOzq5vzMVM4A="
+  },
+  "com/badlogicgames/gdx#gdx-platform/1.10.0": {
+   "pom": "sha256-3jAHeUCQqrP43j+EUMT8baNr3cdnl9E+8r+RsiQzPQw="
+  },
+  "com/badlogicgames/gdx#gdx-platform/1.10.0/natives-desktop": {
+   "jar": "sha256-CUvIkr+UISzmdLtaO+sUyYUwwf9vac1OQ4uTpvVWask="
+  },
+  "com/badlogicgames/gdx#gdx/1.10.0": {
+   "jar": "sha256-/7SbBnEeNLGhdd8XMRsPOuDoW/RsVpoTfsANKRuyyuE=",
+   "pom": "sha256-vhyhtPolCV13nAxCdpMKDe/64+lYsnhuycZtx/LxN9Y="
+  },
+  "com/badlogicgames/jlayer#jlayer/1.0.1-gdx": {
+   "jar": "sha256-qrze3C4/pBxOE4hwUj10MzfxiZMQgGMLoaIoVTjNAPs=",
+   "pom": "sha256-nGCRe2JnOIvFeWpSDswPF8ed2hVGUM0FQdTEE4ghv0k="
+  },
+  "org/jcraft#jorbis/0.0.17": {
+   "jar": "sha256-4GfymjcBQmtn7ZcwNpScbljKW7U+73JAsuceKG0lKp4=",
+   "pom": "sha256-GN47DZMq+Zgy202DL2g1B/vdWgsMJN1oDoTOb1cYLiQ="
+  },
+  "org/json#json/20170516": {
+   "jar": "sha256-gT835IIPGFTopOtPgN+UvxsfLsbDtyaS8jq5pVYlavY=",
+   "pom": "sha256-ZMFVQ6PV2yeaIK6w36A0oqecIVn4zUAd6kj/DyNMGN0="
+  },
+  "org/lwjgl#lwjgl-glfw/3.2.3": {
+   "jar": "sha256-7yec2u7eTKNE51alb4WoXL0Dn3kxARl1Zy3BuQC1nI8=",
+   "pom": "sha256-DY2qM/0T4KBNt+H+299oliGWkx/20Y4giZN9r5Fx7y4="
+  },
+  "org/lwjgl#lwjgl-glfw/3.2.3/natives-linux": {
+   "jar": "sha256-Y99GHednfhZY0TcK5wUBqGx6Qv9H9mkpKNTVvNHmxYk="
+  },
+  "org/lwjgl#lwjgl-glfw/3.2.3/natives-linux-arm32": {
+   "jar": "sha256-E9pTVkPR4RvpMcdKDDa5hdoIJuF2ckSu140IdxwSa3M="
+  },
+  "org/lwjgl#lwjgl-glfw/3.2.3/natives-linux-arm64": {
+   "jar": "sha256-5IkX7vQXhQb20mbEUowS+vlhs3nyN/d3lhTPXc9R0jM="
+  },
+  "org/lwjgl#lwjgl-glfw/3.2.3/natives-macos": {
+   "jar": "sha256-ZOZIODO8lNp/Oc9x75lo/7/zSE8FS+Mz8Cc34eMUidA="
+  },
+  "org/lwjgl#lwjgl-glfw/3.2.3/natives-windows": {
+   "jar": "sha256-GSct3hyelmZGtmayqmtZXr9Zj+dRnNtKsGwbM9jga6w="
+  },
+  "org/lwjgl#lwjgl-glfw/3.2.3/natives-windows-x86": {
+   "jar": "sha256-tva+jC2llyvp41zzlr7sRnXoudkYPBVHXEb8lnKgTU4="
+  },
+  "org/lwjgl#lwjgl-jemalloc/3.2.3": {
+   "jar": "sha256-b3kNvndetWvmOOnZezVTE8DK83TxNUWZZnB1ahXL/m8=",
+   "pom": "sha256-rl4zlsr8aV3BVRgNcIGkkFAlYUlBzd8Iz5llXvG02bI="
+  },
+  "org/lwjgl#lwjgl-jemalloc/3.2.3/natives-linux": {
+   "jar": "sha256-kET+UTHXjN63S7ezybOhsVX6dTDjtMK5HLMC7rTCnS0="
+  },
+  "org/lwjgl#lwjgl-jemalloc/3.2.3/natives-linux-arm32": {
+   "jar": "sha256-UAuvqQH46bc9lep28RfStuf9fc7YjiqISgCrIf9NlqI="
+  },
+  "org/lwjgl#lwjgl-jemalloc/3.2.3/natives-linux-arm64": {
+   "jar": "sha256-gPCtzfusC3iQexpywu2A1BW2uGWvrd2qTBA3Rymys98="
+  },
+  "org/lwjgl#lwjgl-jemalloc/3.2.3/natives-macos": {
+   "jar": "sha256-b/7STgWbCRdgdU1rCrWuWUkNBMIJ+EuEpXHxy9ZS5EE="
+  },
+  "org/lwjgl#lwjgl-jemalloc/3.2.3/natives-windows": {
+   "jar": "sha256-y9QXTlytKkDRJpMrA9jTlrmzJIQTXV4/KoofNKpLIiQ="
+  },
+  "org/lwjgl#lwjgl-jemalloc/3.2.3/natives-windows-x86": {
+   "jar": "sha256-y/Qtr6UVizabe8U01zYEw5VQdbRI9yMAT/P7HpAd4Qo="
+  },
+  "org/lwjgl#lwjgl-openal/3.2.3": {
+   "jar": "sha256-mxv99go/57psSJdkEdMRV1+yt6fnRX5VidFYhxmCD7A=",
+   "pom": "sha256-E9O+StiSkp6SE78rHUkMbrY3JLjehQ6zrntaKjdmG+8="
+  },
+  "org/lwjgl#lwjgl-openal/3.2.3/natives-linux": {
+   "jar": "sha256-7d0+6RfFkO0g/JssVGO3PRI7LhUCwvlNb3NU7OVT7Xc="
+  },
+  "org/lwjgl#lwjgl-openal/3.2.3/natives-linux-arm32": {
+   "jar": "sha256-oZyXuR9FBUx+7DrViWz/qhIekPD4j3H8X3lo5aL5Hns="
+  },
+  "org/lwjgl#lwjgl-openal/3.2.3/natives-linux-arm64": {
+   "jar": "sha256-YX4XOLZsxZEqmE2shuCDVnuPUHCADFQgsGW2Fk0fyvY="
+  },
+  "org/lwjgl#lwjgl-openal/3.2.3/natives-macos": {
+   "jar": "sha256-1tCCMsvvMw3llL6cQZmpY0q1vsagUTXQt20ygnR/yS0="
+  },
+  "org/lwjgl#lwjgl-openal/3.2.3/natives-windows": {
+   "jar": "sha256-PePin8ODpITjfpIYrezKb6EqNUZV3bu4y+ryuMT2FA4="
+  },
+  "org/lwjgl#lwjgl-openal/3.2.3/natives-windows-x86": {
+   "jar": "sha256-mY6z6IVtwnHCNL5lCh/Urqr/CIFl2Q9SEgURSODtHxw="
+  },
+  "org/lwjgl#lwjgl-opengl/3.2.3": {
+   "jar": "sha256-ELzDdQbgHRR31l8fzwqmcslet4UmWyi38yHIOBCT7aI=",
+   "pom": "sha256-hQ+jXJN9DPfjsxVKW1ujkDFWF1Cino0aoBNphk0wLLA="
+  },
+  "org/lwjgl#lwjgl-opengl/3.2.3/natives-linux": {
+   "jar": "sha256-Rm6LrhgYxMWEdx7gk8inNeJvVvslqB3eVnUWCqovoEU="
+  },
+  "org/lwjgl#lwjgl-opengl/3.2.3/natives-linux-arm32": {
+   "jar": "sha256-FsLVHzvUR4FzhcdTByx4YIsrMCpsZASW1WH93+d1ZAw="
+  },
+  "org/lwjgl#lwjgl-opengl/3.2.3/natives-linux-arm64": {
+   "jar": "sha256-2OMYjUTPv4k33/CcuPClU/hwHw635mSjzKcLcGFtVOw="
+  },
+  "org/lwjgl#lwjgl-opengl/3.2.3/natives-macos": {
+   "jar": "sha256-5LTQzZE41SJxwdXBjkPJrF020acnxH5e5AMctFznMMo="
+  },
+  "org/lwjgl#lwjgl-opengl/3.2.3/natives-windows": {
+   "jar": "sha256-wI494xYyFjrF90b6lF8ZJBQuCFIL2cgbfdG129GwuLs="
+  },
+  "org/lwjgl#lwjgl-opengl/3.2.3/natives-windows-x86": {
+   "jar": "sha256-POzFHWcd92u2DMmu95hM9EVAoKc1i4brAXy7gNj3G3s="
+  },
+  "org/lwjgl#lwjgl-tinyfd/3.2.3": {
+   "jar": "sha256-eklNyHUeXvjLec5xaMfbVmZIE3grkZK7ETDkMpuRQBE=",
+   "pom": "sha256-9JHY/FlAu9WYtNNtbchR///Ugeqj6pE80de/GCJoLI0="
+  },
+  "org/lwjgl#lwjgl-tinyfd/3.2.3/natives-linux": {
+   "jar": "sha256-s9m98zg+6BfMJ5VcWGTYC6NuhtjvSqLH+G3NL6c96Rg="
+  },
+  "org/lwjgl#lwjgl-tinyfd/3.2.3/natives-macos": {
+   "jar": "sha256-Oq75QsQaT+7i1rdrzurx/2vd3/AxWm3domCvBvjrHUQ="
+  },
+  "org/lwjgl#lwjgl-tinyfd/3.2.3/natives-windows": {
+   "jar": "sha256-Q/M1D+EtGrpiB6b28cq72ujoB110OqCcz2hQ8kh6MTo="
+  },
+  "org/lwjgl#lwjgl/3.2.3": {
+   "jar": "sha256-+ZKMO0tUBkOhu9WShtPHF15HCEkmGgwpqBOJ9SJlrYs=",
+   "pom": "sha256-IL2EdryHg3IwMY1rmvYuN1cL2qIqEqJAwwIs0k+t/W0="
+  },
+  "org/lwjgl#lwjgl/3.2.3/natives-linux": {
+   "jar": "sha256-ACgQEp/GrEzfzfGQ4YpkOlAhtjAPSJwQJrvF0AFAyi4="
+  },
+  "org/lwjgl#lwjgl/3.2.3/natives-linux-arm32": {
+   "jar": "sha256-RrY5yizuoll7Z8yeAEgz0OgnEd92q15SzenGTwGdRNY="
+  },
+  "org/lwjgl#lwjgl/3.2.3/natives-linux-arm64": {
+   "jar": "sha256-Pbazlfu2icsYvSetIAVfS8aV7pNZHXHR6kXzEoHG8AM="
+  },
+  "org/lwjgl#lwjgl/3.2.3/natives-macos": {
+   "jar": "sha256-XFIMRlqEA0uLwj4dfs1iG7mcQ3zSVOpGtTGXRI0bgSg="
+  },
+  "org/lwjgl#lwjgl/3.2.3/natives-windows": {
+   "jar": "sha256-vfUZuaqQ95mVQROhXfqEsnPuR4GHaz7N6/GSzk+Iomw="
+  },
+  "org/lwjgl#lwjgl/3.2.3/natives-windows-x86": {
+   "jar": "sha256-Trduz48tvJzT+iexpL+XhOqRxK/DhpEHRhPVv3o03I8="
+  },
+  "org/sonatype/oss#oss-parent/5": {
+   "pom": "sha256-FnjUEgpYXYpjATGu7ExSTZKDmFg7fqthbufVqH9SDT0="
+  },
+  "org/sonatype/oss#oss-parent/7": {
+   "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
+  },
+  "org/sonatype/oss#oss-parent/9": {
+   "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
+  }
+ }
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e33246366f5..bf1de6b1e868 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13242,6 +13242,9 @@ with pkgs;
       { };
   shorter-pixel-dungeon = callPackage ../by-name/sh/shattered-pixel-dungeon/shorter-pixel-dungeon { };
   tower-pixel-dungeon = callPackage ../by-name/sh/shattered-pixel-dungeon/tower-pixel-dungeon { };
+  too-cruel-pixel-dungeon =
+    callPackage ../by-name/sh/shattered-pixel-dungeon/too-cruel-pixel-dungeon
+      { };
 
   # get binaries without data built by Hydra
   simutrans_binaries = lowPrio simutrans.binaries;
