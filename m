From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pelican-wings: init at 1.0.0-beta24
Date: Fri, 30 Jan 2026 21:58:43 +0000
Message-ID: <485480.patch.74ca0ad6b87a@nixpkgs.nixlore.dev>
In-Reply-To: <485480@nixpkgs.nixlore.dev>
References: <485480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485480/commits/74ca0ad6b87ae01f5c1ad85811b1edae539fc116
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pelican-wings/package.nix | 33 +++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/pe/pelican-wings/package.nix

diff --git a/pkgs/by-name/pe/pelican-wings/package.nix b/pkgs/by-name/pe/pelican-wings/package.nix
new file mode 100644
index 000000000000..1292e68da15c
--- /dev/null
+++ b/pkgs/by-name/pe/pelican-wings/package.nix
@@ -0,0 +1,33 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule (finalAttrs: {
+  pname = "pelican-wings";
+  version = "1.0.0-beta24";
+
+  src = fetchFromGitHub {
+    owner = "pelican-dev";
+    repo = "wings";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MveNLXINvxAjJOG9nvXgfSxnEUkHI0Bnqxmgg/0Qu6Q=";
+  };
+
+  vendorHash = "sha256-juiJGX0wax1iIAODAgBUNLlfFg4kd14bB6IeEqohs8U=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/pelican-dev/wings/system.Version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Free game server control panel backend offering high flying security";
+    changelog = "https://github.com/pelican-dev/wings/releases/tag/v${finalAttrs.version}";
+    homepage = "https://pelican.dev";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hythera ];
+    platforms = lib.platforms.linux;
+  };
+})
