From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] firezone-server: unstable-2025-08-31 -> 0-unstable-2025-12-31
Date: Sat, 03 Jan 2026 20:10:53 +0000
Message-ID: <476687.patch.ac0a82ce9c86@nixpkgs.nixlore.dev>
In-Reply-To: <476687@nixpkgs.nixlore.dev>
References: <476687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476687/commits/ac0a82ce9c86ac3b58e0fdce3291b316f9f3f8ce
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fi/firezone-server/0000-add-mua.patch     | 47 ++++++++++---------
 .../0001-remove-hardcoded-domain-config.patch | 14 ++++++
 pkgs/by-name/fi/firezone-server/package.nix   | 33 +++++++------
 3 files changed, 55 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/fi/firezone-server/0001-remove-hardcoded-domain-config.patch

diff --git a/pkgs/by-name/fi/firezone-server/0000-add-mua.patch b/pkgs/by-name/fi/firezone-server/0000-add-mua.patch
index 17ee4bdf2d1f..e594bcc1d1b5 100644
--- a/pkgs/by-name/fi/firezone-server/0000-add-mua.patch
+++ b/pkgs/by-name/fi/firezone-server/0000-add-mua.patch
@@ -1,8 +1,8 @@
-diff --git a/elixir/apps/domain/lib/domain/config/definitions.ex b/elixir/apps/domain/lib/domain/config/definitions.ex
-index 3bf383eac..ed0521045 100644
---- a/elixir/apps/domain/lib/domain/config/definitions.ex
-+++ b/elixir/apps/domain/lib/domain/config/definitions.ex
-@@ -619,6 +619,7 @@ defmodule Domain.Config.Definitions do
+diff --git a/elixir/lib/portal/config/definitions.ex b/elixir/lib/portal/config/definitions.ex
+index 1bef5a6b6..22857500f 100644
+--- a/elixir/lib/portal/config/definitions.ex
++++ b/elixir/lib/portal/config/definitions.ex
+@@ -560,6 +560,7 @@ defmodule Portal.Config.Definitions do
            Swoosh.Adapters.Mailgun,
            Swoosh.Adapters.Mailjet,
            Swoosh.Adapters.Mandrill,
@@ -11,25 +11,28 @@ index 3bf383eac..ed0521045 100644
            Swoosh.Adapters.ProtonBridge,
            Swoosh.Adapters.SMTP,
 diff --git a/elixir/mix.exs b/elixir/mix.exs
-index df90739df..5c53e4383 100644
+index 01ca3dc3d..dc7f27150 100644
 --- a/elixir/mix.exs
 +++ b/elixir/mix.exs
-@@ -50,6 +50,8 @@ defmodule Firezone.MixProject do
-       # Formatter doesn't track dependencies of children applications
-       {:phoenix, "~> 1.7.0"},
-       {:phoenix_live_view, "~> 1.0.0-rc.0"},
--      {:floki, "~> 0.37.0"}
-+      {:floki, "~> 0.37.0"},
+@@ -133,6 +133,10 @@ defmodule Portal.MixProject do
+       {:credo, "~> 1.5", only: [:dev, :test], runtime: false},
+       {:dialyxir, "~> 1.1", only: [:dev, :test], runtime: false},
+       {:mix_audit, "~> 2.1", only: [:dev, :test]},
+-      {:sobelow, "~> 0.12", only: [:dev, :test]}
++      {:sobelow, "~> 0.12", only: [:dev, :test]},
++
++      # SMTP adapter
 +      {:mua, "~> 0.2.0"},
-+      {:mail, "~> 0.3.0"}
++      {:mail, "~> 0.4.0"}
      ]
    end
 diff --git a/elixir/config/runtime.exs b/elixir/config/runtime.exs
 index abb3171bf77..f9d903e040f 100644
 --- a/elixir/config/runtime.exs
 +++ b/elixir/config/runtime.exs
-@@ -324,5 +324,12 @@ if config_env() == :prod do
-          Domain.Mailer,
+@@ -352,7 +352,14 @@ if config_env() == :prod do
+   config :portal,
+          Portal.Mailer,
           [
             adapter: env_var_to_config!(:outbound_email_adapter),
 -           from_email: env_var_to_config!(:outbound_email_from)
@@ -45,20 +48,20 @@ index abb3171bf77..f9d903e040f 100644
 
    config :workos, WorkOS.Client,
 diff --git a/elixir/mix.lock b/elixir/mix.lock
-index 0b03b58d0..eefb202f4 100644
+index 9d0b66b50..849811458 100644
 --- a/elixir/mix.lock
 +++ b/elixir/mix.lock
-@@ -49,11 +49,13 @@
-   "junit_formatter": {:hex, :junit_formatter, "3.4.0", "d0e8db6c34dab6d3c4154c3b46b21540db1109ae709d6cf99ba7e7a2ce4b1ac2", [:mix], [], "hexpm", "bb36e2ae83f1ced6ab931c4ce51dd3dbef1ef61bb4932412e173b0cfa259dacd"},
+@@ -51,11 +51,13 @@
+   "lazy_html": {:hex, :lazy_html, "0.1.8", "677a8642e644eef8de98f3040e2520d42d0f0f8bd6c5cd49db36504e34dffe91", [:make, :mix], [{:cc_precompiler, "~> 0.1", [hex: :cc_precompiler, repo: "hexpm", optional: false]}, {:elixir_make, "~> 0.9.0", [hex: :elixir_make, repo: "hexpm", optional: false]}, {:fine, "~> 0.1.0", [hex: :fine, repo: "hexpm", optional: false]}], "hexpm", "0d8167d930b704feb94b41414ca7f5779dff9bca7fcf619fcef18de138f08736"},
    "libcluster": {:hex, :libcluster, "3.5.0", "5ee4cfde4bdf32b2fef271e33ce3241e89509f4344f6c6a8d4069937484866ba", [:mix], [{:jason, "~> 1.1", [hex: :jason, repo: "hexpm", optional: false]}, {:telemetry, "~> 1.3", [hex: :telemetry, repo: "hexpm", optional: false]}], "hexpm", "ebf6561fcedd765a4cd43b4b8c04b1c87f4177b5fb3cbdfe40a780499d72f743"},
    "logger_json": {:hex, :logger_json, "7.0.4", "e315f2b9a755504658a745f3eab90d88d2cd7ac2ecfd08c8da94d8893965ab5c", [:mix], [{:decimal, ">= 0.0.0", [hex: :decimal, repo: "hexpm", optional: true]}, {:ecto, "~> 3.11", [hex: :ecto, repo: "hexpm", optional: true]}, {:jason, "~> 1.4", [hex: :jason, repo: "hexpm", optional: true]}, {:plug, "~> 1.15", [hex: :plug, repo: "hexpm", optional: true]}, {:telemetry, "~> 1.0", [hex: :telemetry, repo: "hexpm", optional: true]}], "hexpm", "d1369f8094e372db45d50672c3b91e8888bcd695fdc444a37a0734e96717c45c"},
-+  "mail": {:hex, :mail, "0.3.1", "cb0a14e4ed8904e4e5a08214e686ccf6f9099346885db17d8c309381f865cc5c", [:mix], [], "hexpm", "1db701e89865c1d5fa296b2b57b1cd587587cca8d8a1a22892b35ef5a8e352a6"},
++  "mail": {:hex, :mail, "0.4.4", "2ed92e3b2dedb2013ba8eef9fb7ace3892e0eae1f45c0658738a72c195f7649b", [:mix], [], "hexpm", "bd44bf3e253d8be9c7f2e59b3253aff1efc1c9fa7d8ab4430c96780683faa8e2"},
    "metrics": {:hex, :metrics, "1.0.1", "25f094dea2cda98213cecc3aeff09e940299d950904393b2a29d191c346a8486", [:rebar3], [], "hexpm", "69b09adddc4f74a40716ae54d140f93beb0fb8978d8636eaded0c31b6f099f16"},
    "mime": {:hex, :mime, "2.0.7", "b8d739037be7cd402aee1ba0306edfdef982687ee7e9859bee6198c1e7e2f128", [:mix], [], "hexpm", "6171188e399ee16023ffc5b76ce445eb6d9672e2e241d2df6050f3c771e80ccd"},
    "mimerl": {:hex, :mimerl, "1.4.0", "3882a5ca67fbbe7117ba8947f27643557adec38fa2307490c4c4207624cb213b", [:rebar3], [], "hexpm", "13af15f9f68c65884ecca3a3891d50a7b57d82152792f3e19d88650aa126b144"},
-   "mint": {:hex, :mint, "1.6.2", "af6d97a4051eee4f05b5500671d47c3a67dac7386045d87a904126fd4bbcea2e", [:mix], [{:castore, "~> 0.1.0 or ~> 1.0", [hex: :castore, repo: "hexpm", optional: true]}, {:hpax, "~> 0.1.1 or ~> 0.2.0 or ~> 1.0", [hex: :hpax, repo: "hexpm", optional: false]}], "hexpm", "5ee441dffc1892f1ae59127f74afe8fd82fda6587794278d924e4d90ea3d63f9"},
+   "mint": {:hex, :mint, "1.7.1", "113fdb2b2f3b59e47c7955971854641c61f378549d73e829e1768de90fc1abf1", [:mix], [{:castore, "~> 0.1.0 or ~> 1.0", [hex: :castore, repo: "hexpm", optional: true]}, {:hpax, "~> 0.1.1 or ~> 0.2.0 or ~> 1.0", [hex: :hpax, repo: "hexpm", optional: false]}], "hexpm", "fceba0a4d0f24301ddee3024ae116df1c3f4bb7a563a731f45fdfeb9d39a231b"},
    "mix_audit": {:hex, :mix_audit, "2.1.5", "c0f77cee6b4ef9d97e37772359a187a166c7a1e0e08b50edf5bf6959dfe5a016", [:make, :mix], [{:jason, "~> 1.4", [hex: :jason, repo: "hexpm", optional: false]}, {:yaml_elixir, "~> 2.11", [hex: :yaml_elixir, repo: "hexpm", optional: false]}], "hexpm", "87f9298e21da32f697af535475860dc1d3617a010e0b418d2ec6142bc8b42d69"},
-+  "mua": {:hex, :mua, "0.2.4", "a9172ab0a1ac8732cf2699d739ceac3febcb9b4ffc540260ad2e32c0b6632af9", [:mix], [{:castore, "~> 0.1.0 or ~> 1.0", [hex: :castore, repo: "hexpm", optional: true]}], "hexpm", "e7e4dacd5ad65f13e3542772e74a159c00bd2d5579e729e9bb72d2c73a266fb7"},
++  "mua": {:hex, :mua, "0.2.6", "e7b05ade4eed6c99a6fecdd8b7f160c8bfcb78432583fdb0fc04d41a72908bee", [:mix], [{:castore, "~> 0.1.0 or ~> 1.0", [hex: :castore, repo: "hexpm", optional: true]}], "hexpm", "c8bd1417dc18208eed3a3e0f1b847930e7b649e3e71165d2934f3b1ba62b3c18"},
    "multipart": {:hex, :multipart, "0.4.0", "634880a2148d4555d050963373d0e3bbb44a55b2badd87fa8623166172e9cda0", [:mix], [{:mime, "~> 1.2 or ~> 2.0", [hex: :mime, repo: "hexpm", optional: false]}], "hexpm", "3c5604bc2fb17b3137e5d2abdf5dacc2647e60c5cc6634b102cf1aef75a06f0a"},
-   "nimble_csv": {:hex, :nimble_csv, "1.3.0", "b7f998dc62b222bce9596e46f028c7a5af04cb5dde6df2ea197c583227c54971", [:mix], [], "hexpm", "41ccdc18f7c8f8bb06e84164fc51635321e80d5a3b450761c4997d620925d619"},
    "nimble_options": {:hex, :nimble_options, "1.1.1", "e3a492d54d85fc3fd7c5baf411d9d2852922f66e69476317787a7b2bb000a61b", [:mix], [], "hexpm", "821b2470ca9442c4b6984882fe9bb0389371b8ddec4d45a9504f00a66f650b44"},
+   "nimble_ownership": {:hex, :nimble_ownership, "1.0.2", "fa8a6f2d8c592ad4d79b2ca617473c6aefd5869abfa02563a77682038bf916cf", [:mix], [], "hexpm", "098af64e1f6f8609c6672127cfe9e9590a5d3fcdd82bc17a377b8692fd81a879"},
diff --git a/pkgs/by-name/fi/firezone-server/0001-remove-hardcoded-domain-config.patch b/pkgs/by-name/fi/firezone-server/0001-remove-hardcoded-domain-config.patch
new file mode 100644
index 000000000000..009bc8545dd7
--- /dev/null
+++ b/pkgs/by-name/fi/firezone-server/0001-remove-hardcoded-domain-config.patch
@@ -0,0 +1,14 @@
+diff --git a/elixir/config/config.exs b/elixir/config/config.exs
+index a6f03614e..4448410a8 100644
+--- a/elixir/config/config.exs
++++ b/elixir/config/config.exs
+@@ -18,9 +18,6 @@ config :portal, generators: [binary_id: true]
+
+ config :portal, sql_sandbox: false
+
+-# Don't run manual migrations by default
+-config :portal, run_manual_migrations: false
+-
+ config :portal, Portal.Repo,
+   hostname: "localhost",
+   username: "postgres",
diff --git a/pkgs/by-name/fi/firezone-server/package.nix b/pkgs/by-name/fi/firezone-server/package.nix
index 0e44d761a1e2..0d9dcb8a163e 100644
--- a/pkgs/by-name/fi/firezone-server/package.nix
+++ b/pkgs/by-name/fi/firezone-server/package.nix
@@ -10,41 +10,40 @@
   nodejs,
   tailwindcss_3,
   esbuild,
-
-  mixReleaseName ? "domain", # "domain" "web" or "api"
 }:
 beam27Packages.mixRelease rec {
-  pname = "firezone-server-${mixReleaseName}";
-  version = "0-unstable-2025-08-31";
+  pname = "firezone-server";
+  version = "0-unstable-2025-12-31";
 
   src = "${
     fetchFromGitHub {
       owner = "firezone";
       repo = "firezone";
-      rev = "f86719db19b848ab757995361032c1f2b7927d13";
-      hash = "sha256-MrW+mnVMi3mOwkcWDsY84rVBaX1qJPmqkecdH8I2ng0=";
+      rev = "96ca73bf827339cdae2258cf64230fd0407f29f6";
+      hash = "sha256-ip648m9aC5xXJmz29nuCePSTnTMJeZGhybaV1ykTRpo=";
 
       # This is necessary to allow sending mails via SMTP, as the default
       # SMTP adapter is current broken: https://github.com/swoosh/swoosh/issues/785
       postFetch = ''
-        ${lib.getExe gitMinimal} -C $out apply ${./0000-add-mua.patch}
+        ${lib.getExe gitMinimal} -C $out apply ${./0000-add-mua.patch} ${./0001-remove-hardcoded-domain-config.patch}
       '';
     }
   }/elixir";
 
   pnpmDeps = fetchPnpmDeps {
-    inherit pname version;
+    inherit pname version src;
     pnpm = pnpm_9;
-    src = "${src}/apps/web/assets";
+    sourceRoot = "elixir/assets";
     fetcherVersion = 3;
-    hash = "sha256-tB0y3T/dZBe8BHz7AV913zQ4oQu7VLyqHCnzBycNg18=";
+    hash = "sha256-dqPd+5P7Yr26Uwgji249LTDa3aUiCRtZwt7fwOj7lYg=";
   };
-  pnpmRoot = "apps/web/assets";
+  pnpmRoot = "assets";
 
   preBuild = ''
     cat >> config/config.exs <<EOF
     config :tailwind, path: "${lib.getExe tailwindcss_3}"
     config :esbuild, path: "${lib.getExe esbuild}"
+    config :portal, run_manual_migrations: true
     EOF
 
     cat >> config/runtime.exs <<EOF
@@ -53,12 +52,12 @@ beam27Packages.mixRelease rec {
   '';
 
   postBuild = ''
-    pushd apps/web
+    # New firezone structure - no longer an umbrella app
+    # Assets are in portal_web application
     # for external task you need a workaround for the no deps check flag
     # https://github.com/phoenixframework/phoenix/issues/2690
     mix do deps.loadpaths --no-deps-check, assets.deploy
-    mix do deps.loadpaths --no-deps-check, phx.digest priv/static
-    popd
+    mix do deps.loadpaths --no-deps-check, phx.digest
   '';
 
   nativeBuildInputs = [
@@ -67,12 +66,12 @@ beam27Packages.mixRelease rec {
     nodejs
   ];
 
-  inherit mixReleaseName;
+  mixReleaseName = "portal";
 
   mixFodDeps = beam27Packages.fetchMixDeps {
     pname = "mix-deps-${pname}-${version}";
     inherit src version;
-    hash = "sha256-h3l7HK9dxNmkHWfJyCOCXmCvFOK+mZtmszhRv0zxqoo=";
+    hash = "sha256-MlY8TO+tqaq8kpOYfxpwvLAvdrUJqnmKiZ6+MOzcGB0=";
   };
 
   passthru.tests = {
@@ -87,7 +86,7 @@ beam27Packages.mixRelease rec {
       oddlama
       patrickdag
     ];
-    mainProgram = mixReleaseName;
+    mainProgram = "portal";
     platforms = lib.platforms.linux;
   };
 }
