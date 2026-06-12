From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-vandelay: init at 1.0.2
Date: Fri, 12 Jun 2026 00:52:25 +0000
Message-ID: <530899.patch.06a0e10bd7da@nixpkgs.nixlore.dev>
In-Reply-To: <530899@nixpkgs.nixlore.dev>
References: <530899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530899/commits/06a0e10bd7daa74bc186a38f253ec303ac5a17e8
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add jmap import and export tool which may aid in planned refactor work
for stalwart NixOS module

* changelog: https://github.com/stalwartlabs/vandelay/releases/tag/v1.0.2

Related to: #511880

---

implement pr feedback:

* https://github.com/NixOS/nixpkgs/pull/530899#discussion_r3406372237
* https://github.com/NixOS/nixpkgs/pull/530899#discussion_r3406387919
* https://github.com/NixOS/nixpkgs/pull/530899#discussion_r3406391991
---
 pkgs/by-name/st/stalwart-vandelay/package.nix | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/st/stalwart-vandelay/package.nix

diff --git a/pkgs/by-name/st/stalwart-vandelay/package.nix b/pkgs/by-name/st/stalwart-vandelay/package.nix
new file mode 100644
index 000000000000..471c5029d1a1
--- /dev/null
+++ b/pkgs/by-name/st/stalwart-vandelay/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  cacert,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vandelay";
+  version = "1.0.2";
+  src = fetchFromGitHub {
+    owner = "stalwartlabs";
+    repo = "vandelay";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RwcSwgzAqagm4JpNXptnXbHhtl7KoyPoiuSf2kBwzt8=";
+  };
+  cargoHash = "sha256-hxnnBy7YpwYhxw1jtGckNt0zU/6sdsXC8geFuwIJjWE=";
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+  # called `Result::unwrap()` on an `Err` value: Tls("rustls platform verifier: unexpected error: No CA certificates were loaded from the system")
+  nativeCheckInputs = [
+    cacert
+  ];
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  meta = {
+    description = "JMAP importer-exporter (and backup tool)";
+    longDescription = ''
+      One-shot account migration and backup across JMAP, IMAP, CalDAV, CardDAV, WebDAV, ManageSieve, Maildir, Google Takeout and Microsoft Exchange.
+    '';
+    homepage = "https://github.com/stalwartlabs/vandelay";
+    changelog = "https://github.com/stalwartlabs/vandelay/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.OR [
+      lib.licenses.mit
+      lib.licenses.apsl20
+    ];
+    mainProgram = "vandelay";
+    maintainers = with lib.maintainers; [
+      debtquity
+    ];
+  };
+})
