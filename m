From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.elixir_1_21: init at 1.21.0-rc.0
Date: Tue, 01 Dec 2026 01:00:38 +0000
Message-ID: <595891.patch.046dcc16b929@nixpkgs.nixlore.dev>
In-Reply-To: <595891@nixpkgs.nixlore.dev>
References: <595891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595891/commits/046dcc16b929b6dfc442b55d9c04ec8fc00d5bcb
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/default.nix     | 4 ++++
 pkgs/development/interpreters/elixir/1.21.nix | 7 +++++++
 pkgs/top-level/beam-packages.nix              | 1 +
 3 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/interpreters/elixir/1.21.nix

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index 686fedb24d6d..f270f9a00712 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -47,6 +47,10 @@ makeScopeWithSplicing' {
       # BEAM-based languages.
       elixir = self.elixir_1_18;
 
+      elixir_1_21 = callPackage ../interpreters/elixir/1.21.nix {
+        debugInfo = true;
+      };
+
       elixir_1_20 = callPackage ../interpreters/elixir/1.20.nix {
         debugInfo = true;
       };
diff --git a/pkgs/development/interpreters/elixir/1.21.nix b/pkgs/development/interpreters/elixir/1.21.nix
new file mode 100644
index 000000000000..b2acb336ad1f
--- /dev/null
+++ b/pkgs/development/interpreters/elixir/1.21.nix
@@ -0,0 +1,7 @@
+import ./generic-builder.nix {
+  version = "1.21.0-rc.0";
+  hash = "sha256-zkl6i2fiIPbLR1GP0FhYPK5jOaCJ+Mi3aFRRujWr7bk=";
+  # https://elixir.hexdocs.pm/1.21.0-rc.0/compatibility-and-deprecations.html#between-elixir-and-erlang-otp
+  minimumOTPVersion = "27";
+  maximumOTPVersion = "29";
+}
diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index 47a3397f8273..d24c9e8ac17a 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -65,6 +65,7 @@ in
     # `beam.packages.erlang_27.elixir`.
     inherit (self.packages.erlang)
       elixir
+      elixir_1_21
       elixir_1_20
       elixir_1_19
       elixir_1_18
