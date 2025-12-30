From: =?utf-8?q?Leon_Schwarz=C3=A4ugl?= <leon.schwarzaeugl@imba.oeaw.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firezone-server: fix mua adapter patch
Date: Tue, 30 Dec 2025 22:50:21 +0000
Message-ID: <475432.patch.98c56c6e4828@nixpkgs.nixlore.dev>
In-Reply-To: <475432@nixpkgs.nixlore.dev>
References: <475432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475432/commits/98c56c6e4828a2a2b20317ad9e3c646dd3c936e4
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fi/firezone-server/0000-add-mua.patch     | 24 ++++++++++++++++---
 pkgs/by-name/fi/firezone-server/package.nix   |  2 +-
 2 files changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/firezone-server/0000-add-mua.patch b/pkgs/by-name/fi/firezone-server/0000-add-mua.patch
index cee9e1ef64fc..17ee4bdf2d1f 100644
--- a/pkgs/by-name/fi/firezone-server/0000-add-mua.patch
+++ b/pkgs/by-name/fi/firezone-server/0000-add-mua.patch
@@ -14,7 +14,7 @@ diff --git a/elixir/mix.exs b/elixir/mix.exs
 index df90739df..5c53e4383 100644
 --- a/elixir/mix.exs
 +++ b/elixir/mix.exs
-@@ -50,7 +50,9 @@ defmodule Firezone.MixProject do
+@@ -50,6 +50,8 @@ defmodule Firezone.MixProject do
        # Formatter doesn't track dependencies of children applications
        {:phoenix, "~> 1.7.0"},
        {:phoenix_live_view, "~> 1.0.0-rc.0"},
@@ -24,7 +24,26 @@ index df90739df..5c53e4383 100644
 +      {:mail, "~> 0.3.0"}
      ]
    end
- 
+diff --git a/elixir/config/runtime.exs b/elixir/config/runtime.exs
+index abb3171bf77..f9d903e040f 100644
+--- a/elixir/config/runtime.exs
++++ b/elixir/config/runtime.exs
+@@ -324,5 +324,12 @@ if config_env() == :prod do
+          Domain.Mailer,
+          [
+            adapter: env_var_to_config!(:outbound_email_adapter),
+-           from_email: env_var_to_config!(:outbound_email_from)
++           from_email: env_var_to_config!(:outbound_email_from),
++           protocol: String.to_atom(System.get_env("OUTBOUND_EMAIL_SMTP_PROTOCOL")),
++           relay: System.get_env("OUTBOUND_EMAIL_SMTP_HOST"),
++           port: String.to_integer(System.get_env("OUTBOUND_EMAIL_SMTP_PORT")),
++           auth: [
++             username: System.get_env("OUTBOUND_EMAIL_SMTP_USERNAME"),
++             password: System.get_env("OUTBOUND_EMAIL_SMTP_PASSWORD")
++           ]
+          ] ++ env_var_to_config!(:outbound_email_adapter_opts)
+
+   config :workos, WorkOS.Client,
 diff --git a/elixir/mix.lock b/elixir/mix.lock
 index 0b03b58d0..eefb202f4 100644
 --- a/elixir/mix.lock
@@ -43,4 +62,3 @@ index 0b03b58d0..eefb202f4 100644
    "multipart": {:hex, :multipart, "0.4.0", "634880a2148d4555d050963373d0e3bbb44a55b2badd87fa8623166172e9cda0", [:mix], [{:mime, "~> 1.2 or ~> 2.0", [hex: :mime, repo: "hexpm", optional: false]}], "hexpm", "3c5604bc2fb17b3137e5d2abdf5dacc2647e60c5cc6634b102cf1aef75a06f0a"},
    "nimble_csv": {:hex, :nimble_csv, "1.3.0", "b7f998dc62b222bce9596e46f028c7a5af04cb5dde6df2ea197c583227c54971", [:mix], [], "hexpm", "41ccdc18f7c8f8bb06e84164fc51635321e80d5a3b450761c4997d620925d619"},
    "nimble_options": {:hex, :nimble_options, "1.1.1", "e3a492d54d85fc3fd7c5baf411d9d2852922f66e69476317787a7b2bb000a61b", [:mix], [], "hexpm", "821b2470ca9442c4b6984882fe9bb0389371b8ddec4d45a9504f00a66f650b44"},
-
diff --git a/pkgs/by-name/fi/firezone-server/package.nix b/pkgs/by-name/fi/firezone-server/package.nix
index 44e7d26a8c08..f2d302a66f61 100644
--- a/pkgs/by-name/fi/firezone-server/package.nix
+++ b/pkgs/by-name/fi/firezone-server/package.nix
@@ -22,7 +22,7 @@ beamPackages.mixRelease rec {
       owner = "firezone";
       repo = "firezone";
       rev = "f86719db19b848ab757995361032c1f2b7927d13";
-      hash = "sha256-YvPxLEE6pdILrABWCZs7ebf6i3Inm1k/YkotZgI7A2k=";
+      hash = "sha256-MrW+mnVMi3mOwkcWDsY84rVBaX1qJPmqkecdH8I2ng0=";
 
       # This is necessary to allow sending mails via SMTP, as the default
       # SMTP adapter is current broken: https://github.com/swoosh/swoosh/issues/785
