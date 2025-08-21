From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/31] terraform-landscape: move to by-name
Date: Thu, 21 Aug 2025 08:34:12 +0000
Message-ID: <435514.patch.9fe697e30c16@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/9fe697e30c16e0c7ecb69c1441f307b8462dff81
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/terraform-landscape/Gemfile       |  3 -
 .../cluster/terraform-landscape/Gemfile.lock  | 27 -------
 .../cluster/terraform-landscape/default.nix   | 26 ------
 .../cluster/terraform-landscape/gemset.nix    | 80 -------------------
 pkgs/by-name/te/terraform-landscape/Gemfile   |  3 +
 .../te/terraform-landscape/Gemfile.lock       | 27 +++++++
 .../by-name/te/terraform-landscape/gemset.nix | 80 +++++++++++++++++++
 .../te/terraform-landscape/package.nix        | 26 ++++++
 pkgs/top-level/all-packages.nix               |  2 -
 9 files changed, 136 insertions(+), 138 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/terraform-landscape/Gemfile
 delete mode 100644 pkgs/applications/networking/cluster/terraform-landscape/Gemfile.lock
 delete mode 100644 pkgs/applications/networking/cluster/terraform-landscape/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/terraform-landscape/gemset.nix
 create mode 100644 pkgs/by-name/te/terraform-landscape/Gemfile
 create mode 100644 pkgs/by-name/te/terraform-landscape/Gemfile.lock
 create mode 100644 pkgs/by-name/te/terraform-landscape/gemset.nix
 create mode 100644 pkgs/by-name/te/terraform-landscape/package.nix

diff --git a/pkgs/applications/networking/cluster/terraform-landscape/Gemfile b/pkgs/applications/networking/cluster/terraform-landscape/Gemfile
deleted file mode 100644
index 38ea0aec7f43..000000000000
--- a/pkgs/applications/networking/cluster/terraform-landscape/Gemfile
+++ /dev/null
@@ -1,3 +0,0 @@
-source 'https://rubygems.org'
-gem 'terraform_landscape'
-gem 'abbrev'
diff --git a/pkgs/applications/networking/cluster/terraform-landscape/Gemfile.lock b/pkgs/applications/networking/cluster/terraform-landscape/Gemfile.lock
deleted file mode 100644
index 90e90dcc3f66..000000000000
--- a/pkgs/applications/networking/cluster/terraform-landscape/Gemfile.lock
+++ /dev/null
@@ -1,27 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    abbrev (0.1.2)
-    colorize (0.8.1)
-    commander (4.6.0)
-      highline (~> 2.0.0)
-    diffy (3.4.3)
-    highline (2.0.3)
-    polyglot (0.3.5)
-    terraform_landscape (0.3.4)
-      colorize (~> 0.7)
-      commander (~> 4.4)
-      diffy (~> 3.0)
-      treetop (~> 1.6)
-    treetop (1.6.14)
-      polyglot (~> 0.3)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  abbrev
-  terraform_landscape
-
-BUNDLED WITH
-   2.6.2
diff --git a/pkgs/applications/networking/cluster/terraform-landscape/default.nix b/pkgs/applications/networking/cluster/terraform-landscape/default.nix
deleted file mode 100644
index 637a5d526230..000000000000
--- a/pkgs/applications/networking/cluster/terraform-landscape/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "terraform_landscape";
-
-  gemdir = ./.;
-  exes = [ "landscape" ];
-
-  passthru.updateScript = bundlerUpdateScript "terraform-landscape";
-
-  meta = with lib; {
-    description = "Improve Terraform's plan output to be easier to read and understand";
-    homepage = "https://github.com/coinbase/terraform-landscape";
-    license = with licenses; asl20;
-    maintainers = with maintainers; [
-      mbode
-      manveru
-      nicknovitski
-    ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/applications/networking/cluster/terraform-landscape/gemset.nix b/pkgs/applications/networking/cluster/terraform-landscape/gemset.nix
deleted file mode 100644
index 2f67a79e60a1..000000000000
--- a/pkgs/applications/networking/cluster/terraform-landscape/gemset.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  colorize = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "133rqj85n400qk6g3dhf2bmfws34mak1wqihvh3bgy9jhajw580b";
-      type = "gem";
-    };
-    version = "0.8.1";
-  };
-  commander = {
-    dependencies = [ "highline" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1n8k547hqq9hvbyqbx2qi08g0bky20bbjca1df8cqq5frhzxq7bx";
-      type = "gem";
-    };
-    version = "4.6.0";
-  };
-  diffy = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "19xaz5qmw0kg1rdsjh13vk7674bpcmjy6cnddx1cvl80vgkvjr22";
-      type = "gem";
-    };
-    version = "3.4.3";
-  };
-  highline = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0yclf57n2j3cw8144ania99h1zinf8q3f5zrhqa754j6gl95rp9d";
-      type = "gem";
-    };
-    version = "2.0.3";
-  };
-  polyglot = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1bqnxwyip623d8pr29rg6m8r0hdg08fpr2yb74f46rn1wgsnxmjr";
-      type = "gem";
-    };
-    version = "0.3.5";
-  };
-  terraform_landscape = {
-    dependencies = [
-      "colorize"
-      "commander"
-      "diffy"
-      "treetop"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1lcsqasn8k2i6kxy9sv76mvf8s60qkdg3a3sb5shj6lvh2dk8n8s";
-      type = "gem";
-    };
-    version = "0.3.4";
-  };
-  treetop = {
-    dependencies = [ "polyglot" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1m5fqy7vq6y7bgxmw7jmk7y6pla83m16p7lb41lbqgg53j8x2cds";
-      type = "gem";
-    };
-    version = "1.6.14";
-  };
-}
diff --git a/pkgs/by-name/te/terraform-landscape/Gemfile b/pkgs/by-name/te/terraform-landscape/Gemfile
new file mode 100644
index 000000000000..38ea0aec7f43
--- /dev/null
+++ b/pkgs/by-name/te/terraform-landscape/Gemfile
@@ -0,0 +1,3 @@
+source 'https://rubygems.org'
+gem 'terraform_landscape'
+gem 'abbrev'
diff --git a/pkgs/by-name/te/terraform-landscape/Gemfile.lock b/pkgs/by-name/te/terraform-landscape/Gemfile.lock
new file mode 100644
index 000000000000..90e90dcc3f66
--- /dev/null
+++ b/pkgs/by-name/te/terraform-landscape/Gemfile.lock
@@ -0,0 +1,27 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    abbrev (0.1.2)
+    colorize (0.8.1)
+    commander (4.6.0)
+      highline (~> 2.0.0)
+    diffy (3.4.3)
+    highline (2.0.3)
+    polyglot (0.3.5)
+    terraform_landscape (0.3.4)
+      colorize (~> 0.7)
+      commander (~> 4.4)
+      diffy (~> 3.0)
+      treetop (~> 1.6)
+    treetop (1.6.14)
+      polyglot (~> 0.3)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  abbrev
+  terraform_landscape
+
+BUNDLED WITH
+   2.6.2
diff --git a/pkgs/by-name/te/terraform-landscape/gemset.nix b/pkgs/by-name/te/terraform-landscape/gemset.nix
new file mode 100644
index 000000000000..2f67a79e60a1
--- /dev/null
+++ b/pkgs/by-name/te/terraform-landscape/gemset.nix
@@ -0,0 +1,80 @@
+{
+  colorize = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "133rqj85n400qk6g3dhf2bmfws34mak1wqihvh3bgy9jhajw580b";
+      type = "gem";
+    };
+    version = "0.8.1";
+  };
+  commander = {
+    dependencies = [ "highline" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1n8k547hqq9hvbyqbx2qi08g0bky20bbjca1df8cqq5frhzxq7bx";
+      type = "gem";
+    };
+    version = "4.6.0";
+  };
+  diffy = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "19xaz5qmw0kg1rdsjh13vk7674bpcmjy6cnddx1cvl80vgkvjr22";
+      type = "gem";
+    };
+    version = "3.4.3";
+  };
+  highline = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0yclf57n2j3cw8144ania99h1zinf8q3f5zrhqa754j6gl95rp9d";
+      type = "gem";
+    };
+    version = "2.0.3";
+  };
+  polyglot = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1bqnxwyip623d8pr29rg6m8r0hdg08fpr2yb74f46rn1wgsnxmjr";
+      type = "gem";
+    };
+    version = "0.3.5";
+  };
+  terraform_landscape = {
+    dependencies = [
+      "colorize"
+      "commander"
+      "diffy"
+      "treetop"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1lcsqasn8k2i6kxy9sv76mvf8s60qkdg3a3sb5shj6lvh2dk8n8s";
+      type = "gem";
+    };
+    version = "0.3.4";
+  };
+  treetop = {
+    dependencies = [ "polyglot" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1m5fqy7vq6y7bgxmw7jmk7y6pla83m16p7lb41lbqgg53j8x2cds";
+      type = "gem";
+    };
+    version = "1.6.14";
+  };
+}
diff --git a/pkgs/by-name/te/terraform-landscape/package.nix b/pkgs/by-name/te/terraform-landscape/package.nix
new file mode 100644
index 000000000000..637a5d526230
--- /dev/null
+++ b/pkgs/by-name/te/terraform-landscape/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "terraform_landscape";
+
+  gemdir = ./.;
+  exes = [ "landscape" ];
+
+  passthru.updateScript = bundlerUpdateScript "terraform-landscape";
+
+  meta = with lib; {
+    description = "Improve Terraform's plan output to be easier to read and understand";
+    homepage = "https://github.com/coinbase/terraform-landscape";
+    license = with licenses; asl20;
+    maintainers = with maintainers; [
+      mbode
+      manveru
+      nicknovitski
+    ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 043fdf15e6d8..92c4f7c14be1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15745,8 +15745,6 @@ with pkgs;
 
   terraforming = callPackage ../applications/networking/cluster/terraforming { };
 
-  terraform-landscape = callPackage ../applications/networking/cluster/terraform-landscape { };
-
   vaultenv = haskell.lib.justStaticExecutables haskellPackages.vaultenv;
 
   vaultwarden-sqlite = vaultwarden;
