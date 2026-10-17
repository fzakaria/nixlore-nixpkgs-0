From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llama-cpp-sycl: init at 0.6.0
Date: Sat, 17 Oct 2026 08:39:07 +0000
Message-ID: <575183.patch.1b26ddb6cd15@nixpkgs.nixlore.dev>
In-Reply-To: <575183@nixpkgs.nixlore.dev>
References: <575183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575183/commits/1b26ddb6cd1584278b9228950bd4f75af4a4c91d
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp-sycl/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 pkgs/by-name/ll/llama-cpp-sycl/package.nix

diff --git a/pkgs/by-name/ll/llama-cpp-sycl/package.nix b/pkgs/by-name/ll/llama-cpp-sycl/package.nix
new file mode 100644
index 000000000000..9df7bf82762b
--- /dev/null
+++ b/pkgs/by-name/ll/llama-cpp-sycl/package.nix
@@ -0,0 +1,9 @@
+{ llama-cpp }:
+
+# nixpkgs-update: no auto update
+(llama-cpp.override { syclSupport = true; }).overrideAttrs (oldAttrs: {
+  meta = oldAttrs.meta // {
+    # Re-anchor meta.position here so nixpkgs-update sees the opt-out above.
+    inherit (oldAttrs.meta) description;
+  };
+})
