From: "Sim-hu" <gisa0142@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam.packages.erlang_24: init at 24.3.4.17
Date: Fri, 27 Mar 2026 11:12:08 +0000
Message-ID: <504021.patch.ee8232a24aaa@nixpkgs.nixlore.dev>
In-Reply-To: <504021@nixpkgs.nixlore.dev>
References: <504021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504021/commits/ee8232a24aaabfbf4aaaa94e26a8a8b2f889ebc4
X-GitHub-Login: Sim-hu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add beam.packages.erlang_24 with OTP 24.3.4.17, enabling
beam.packages.erlang_24.elixir_1_15 which requires OTP 24-26.
Includes a patch for dist.c to fix a GCC 14+ build failure where
'bool' is used as a C variable name conflicting with the C23 keyword.
---
 pkgs/development/interpreters/erlang/24.nix |  6 ++++++
 pkgs/top-level/beam-packages.nix            | 15 +++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/interpreters/erlang/24.nix

diff --git a/pkgs/development/interpreters/erlang/24.nix b/pkgs/development/interpreters/erlang/24.nix
new file mode 100644
index 000000000000..fb11c7e4d343
--- /dev/null
+++ b/pkgs/development/interpreters/erlang/24.nix
@@ -0,0 +1,6 @@
+genericBuilder:
+
+genericBuilder {
+  version = "24.3.4.17";
+  hash = "sha256-V26pZEyFo+c+ztDDkjDNFK6LTw5xzF8gQYepWGNlGKg=";
+}
diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index 915424a82a11..ab91ec523d2f 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -50,6 +50,20 @@ in
       inherit wxSupport systemdSupport;
     };
 
+    erlang_24 =
+      (callErlang ../development/interpreters/erlang/24.nix {
+        inherit wxSupport systemdSupport;
+      }).overrideAttrs
+        (old: {
+          # OTP 24 uses `bool` as a variable name in dist.c, which conflicts
+          # with the C23 keyword in GCC 14+.
+          postPatch = (old.postPatch or "") + ''
+            substituteInPlace erts/emulator/beam/dist.c \
+              --replace-fail 'Eterm bool' 'Eterm spawn_monitor_p' \
+              --replace-fail 'ref, bool' 'ref, spawn_monitor_p'
+          '';
+        });
+
     # Other Beam languages. These are built with `beam.interpreters.erlang`. To
     # access for example elixir built with different version of Erlang, use
     # `beam.packages.erlang_27.elixir`.
@@ -77,5 +91,6 @@ in
     erlang_28 = self.packagesWith self.interpreters.erlang_28;
     erlang_27 = self.packagesWith self.interpreters.erlang_27;
     erlang_26 = self.packagesWith self.interpreters.erlang_26;
+    erlang_24 = self.packagesWith self.interpreters.erlang_24;
   };
 }
