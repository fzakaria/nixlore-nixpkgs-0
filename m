From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smtpeek: init at 1.0.0
Date: Sat, 19 Sep 2026 19:55:45 +0000
Message-ID: <565028.patch.f16046908a9f@nixpkgs.nixlore.dev>
In-Reply-To: <565028@nixpkgs.nixlore.dev>
References: <565028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565028/commits/f16046908a9fb393363c4280016b12bf29593e6d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SMTP user validation

https://github.com/0xricksanchez/SMTPeek
---
 pkgs/by-name/sm/smtpeek/package.nix | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/sm/smtpeek/package.nix

diff --git a/pkgs/by-name/sm/smtpeek/package.nix b/pkgs/by-name/sm/smtpeek/package.nix
new file mode 100644
index 000000000000..ce5a3a57fb13
--- /dev/null
+++ b/pkgs/by-name/sm/smtpeek/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "smtpeek";
+  version = "1.0.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "0xricksanchez";
+    repo = "SMTPeek";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IIsy6MfyjrhuG/6AAYC7hnS/OBv32XPRaQ3L0IYozHM=";
+  };
+
+  cargoHash = "sha256-JowidHb7CPJQVFKFxhBgsObZdDd8Mp1FnATyJzXzb5k=";
+
+  nativeBuildInputs = [ rustPlatform.bindgenHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "SMTP user validation";
+    homepage = "https://github.com/0xricksanchez/SMTPeek";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "smtpeek";
+  };
+})
