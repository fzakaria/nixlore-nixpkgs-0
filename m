From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-init: extend PATH with config instead of overriding
Date: Tue, 17 Feb 2026 14:39:11 +0000
Message-ID: <491409.patch.a8c26dcba087@nixpkgs.nixlore.dev>
In-Reply-To: <491409@nixpkgs.nixlore.dev>
References: <491409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491409/commits/a8c26dcba0879826e5b2dccd9f2563fc8c44d4ca
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The environment created by the enviroment generator s not only is exported
to other generators but also to all services. Thus we cannot override
the PATH with the one from the config but have to extend it.
---
 pkgs/by-name/ni/nixos-init/src/env_generator.rs | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-init/src/env_generator.rs b/pkgs/by-name/ni/nixos-init/src/env_generator.rs
index 69995b601e59..50fc1b22ea88 100644
--- a/pkgs/by-name/ni/nixos-init/src/env_generator.rs
+++ b/pkgs/by-name/ni/nixos-init/src/env_generator.rs
@@ -18,12 +18,23 @@ struct Config(HashMap<String, String>);
 /// Reads the JSON config for the systemd generator environment and prints it in KEY=VALUE format
 /// to stdout. This makes the configured environment variables available for all systemd
 /// generators.
+///
+/// In case of the PATH variable, it extends the PATH read from the environment with the one from
+/// the config.
 fn env_generator_impl() -> Result<()> {
     let content = fs::read(CONFIG_PATH).with_context(|| format!("Failed to read {CONFIG_PATH}"))?;
     let config: Config = serde_json::from_slice(&content).context("Failed to parse config")?;
 
     let mut buffer = Vec::new();
-    for (key, value) in config.0 {
+    for (key, mut value) in config.0 {
+        // If the config contains the PATH env variable, read the current PATH and extend it with
+        // the one from the config.
+        if key == "PATH"
+            && let Some(current_path) = std::env::var("PATH").ok()
+        {
+            value.push(':');
+            value.push_str(&current_path);
+        }
         writeln!(&mut buffer, "{key}=\"{value}\"").context("Failed to write to buffer")?;
     }
 
