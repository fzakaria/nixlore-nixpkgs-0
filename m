From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration-ng: Enable full LTO for release profile
Date: Mon, 22 Sep 2025 20:20:47 +0000
Message-ID: <445322.patch.0077b29ef8d2@nixpkgs.nixlore.dev>
In-Reply-To: <445322@nixpkgs.nixlore.dev>
References: <445322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445322/commits/0077b29ef8d26011b2e44736c5f3bbade7cd84e3
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml b/pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml
index 4055b3c595ac..9b241150d643 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/Cargo.toml
@@ -5,6 +5,12 @@ edition = "2021"
 
 # See more keys and their definitions at https://doc.rust-lang.org/cargo/reference/manifest.html
 
+
+[profile.release]
+codegen-units = 1
+opt-level = 3
+lto = true
+
 [dependencies]
 anyhow = "1.0.82"
 dbus = "0.9.7"
