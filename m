From: "Squawkykaka" <squawkykaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nitrolaunch: init at 0.29.0
Date: Sat, 03 Jan 2026 02:28:00 +0000
Message-ID: <476478.patch.97ed533d0df7@nixpkgs.nixlore.dev>
In-Reply-To: <476478@nixpkgs.nixlore.dev>
References: <476478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476478/commits/97ed533d0df73b6a918ebbeccd07c88ab0c4667d
X-GitHub-Login: Squawkykaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitrolaunch/package.nix | 59 +++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ni/nitrolaunch/package.nix

diff --git a/pkgs/by-name/ni/nitrolaunch/package.nix b/pkgs/by-name/ni/nitrolaunch/package.nix
new file mode 100644
index 000000000000..9380133af3f6
--- /dev/null
+++ b/pkgs/by-name/ni/nitrolaunch/package.nix
@@ -0,0 +1,59 @@
+{
+  symlinkJoin,
+  buildFHSEnv,
+  nitrolaunch-gui-unwrapped,
+  nitrolaunch-cli-unwrapped,
+  extraPkgs ? pkgs: [ ],
+}:
+let
+  fhsEnv = {
+    inherit (nitrolaunch-gui-unwrapped) version;
+    targetPkgs =
+      pkgs:
+      with pkgs;
+      [
+        nitrolaunch-gui-unwrapped
+        nitrolaunch-cli-unwrapped
+        openal
+        glfw3-minecraft
+        alsa-lib
+        libjack2
+        libpulseaudio
+        pipewire
+        libGL
+        libx11
+        libxcursor
+        libxext
+        libxrandr
+        libxxf86vm
+        vulkan-loader
+      ]
+      ++ extraPkgs pkgs;
+  };
+in
+symlinkJoin {
+  name = "nitrolaunch";
+  paths = [
+    (buildFHSEnv (
+      fhsEnv
+      // {
+        pname = "Nitrolaunch";
+        runScript = "Nitrolaunch";
+      }
+    ))
+    (buildFHSEnv (
+      fhsEnv
+      // {
+        pname = "nitro";
+        runScript = "nitro";
+      }
+    ))
+  ];
+  postBuild = ''
+    mkdir -p $out/share
+    ln -s ${nitrolaunch-gui-unwrapped}/share/applications $out/share
+    ln -s ${nitrolaunch-gui-unwrapped}/share/icons $out/share
+  '';
+
+  inherit (nitrolaunch-gui-unwrapped) meta;
+}
