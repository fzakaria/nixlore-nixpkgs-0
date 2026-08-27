From: "luynar" <157303229+luynrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] justray: init at 1.3.1
Date: Thu, 27 Aug 2026 17:05:49 +0000
Message-ID: <557108.patch.70f6034cb11d@nixpkgs.nixlore.dev>
In-Reply-To: <557108@nixpkgs.nixlore.dev>
References: <557108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557108/commits/70f6034cb11d4feb5c3d1254007a891d0edbb894
X-GitHub-Login: luynrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/justray/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ju/justray/package.nix

diff --git a/pkgs/by-name/ju/justray/package.nix b/pkgs/by-name/ju/justray/package.nix
new file mode 100644
index 000000000000..7909dea76e1c
--- /dev/null
+++ b/pkgs/by-name/ju/justray/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "justray";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "luynrs";
+    repo = "justray";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ciu9pwfL29AabxrOzF5ztq5vk3qk4a0/NwX9rUO/6Ao=";
+  };
+
+  vendorHash = "sha256-K3IquEOFkc9E3E6xZTeZhMvz/2oWDz8oa6R4YHs/wsk=";
+  proxyVendor = true;
+
+  subPackages = [ "cmd/justray" "cmd/justrayd" ];
+  tags = [ "with_quic" "with_utls" "with_gvisor" "with_grpc" ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "github.com/luynrs/justray/internal/shared/version.Version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "A modern VPN client that lives in your terminal";
+    homepage = "https://github.com/luynrs/justray";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "justray";
+    platforms = lib.platforms.linux;
+  };
+})
