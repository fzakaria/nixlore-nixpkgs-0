From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] minio-client: mark vulnerable
Date: Sun, 11 Oct 2026 21:33:38 +0000
Message-ID: <572974.patch.5253e078ddc2@nixpkgs.nixlore.dev>
In-Reply-To: <572974@nixpkgs.nixlore.dev>
References: <572974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572974/commits/5253e078ddc23decdd0579be37248161768f3731
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md     | 2 ++
 pkgs/by-name/mi/minio-client/package.nix | 3 +++
 2 files changed, 5 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 1645b739c913..42d06f925419 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -88,6 +88,8 @@
 
 - `keychain` has been updated to 3.x.x, which is a major and breaking rewrite of the program, including its CLI arguments. See [v3](https://github.com/danielrobbins/keychain/releases/tag/3.0.0) release notes for details and migration.
 
+- `minio-client` is no longer maintained and scheduled for removal in 27.05.
+
 - `python3Packages.django-health-check` has been updated to major version 4. See its [migration guide](https://codingjoe.dev/django-health-check/migrate-to-v4/) and [changelog](https://github.com/codingjoe/django-health-check/releases/tag/4.0.0) for breaking changes.
 
 - `jmtpfs` has been removed due to lack of maintenance and fuse3 support.
diff --git a/pkgs/by-name/mi/minio-client/package.nix b/pkgs/by-name/mi/minio-client/package.nix
index 595b72459021..c33911f2c242 100644
--- a/pkgs/by-name/mi/minio-client/package.nix
+++ b/pkgs/by-name/mi/minio-client/package.nix
@@ -42,5 +42,8 @@ buildGoModule (finalAttrs: {
     ];
     mainProgram = "mc";
     license = lib.licenses.asl20;
+    knownVulnerabilities = [
+      "minio-client has been abandoned by upstream and security issues won't be fixed. Users should migrate to alternatives such as awscli2 or rclone."
+    ];
   };
 })
