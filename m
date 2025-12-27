From: "Alexander Stage" <alexander.bugge.stage@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srv: init at 0.1.0
Date: Sat, 27 Dec 2025 11:09:39 +0000
Message-ID: <474540.patch.f3c75d71d540@nixpkgs.nixlore.dev>
In-Reply-To: <474540@nixpkgs.nixlore.dev>
References: <474540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474540/commits/f3c75d71d54077c90736bd75d64d96b8ec30e24a
X-GitHub-Login: stubbedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srv/package.nix | 37 +++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/sr/srv/package.nix

diff --git a/pkgs/by-name/sr/srv/package.nix b/pkgs/by-name/sr/srv/package.nix
new file mode 100644
index 000000000000..9ed1b03d9dae
--- /dev/null
+++ b/pkgs/by-name/sr/srv/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "srv";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "stubbedev";
+    repo = "srv";
+    rev = "v${version}";
+    hash = "sha256-iMoR72iZG4HfGDggyoJzMzo16eiSFKqqLBQF+aZ0m9g=";
+  };
+
+  vendorHash = "sha256-wwoPmFZGqFnPfWIDJ9H+g+d79F6FDB3gwFdrQLhlHHk=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${version}"
+    "-X main.Commit=${src.rev}"
+    "-X main.BuildDate=1970-01-01T00:00:00Z"
+  ];
+
+  meta = {
+    description = "CLI tool for managing sites with Traefik reverse proxy";
+    homepage = "https://github.com/stubbedev/srv";
+    changelog = "https://github.com/stubbedev/srv/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "srv";
+    platforms = lib.platforms.unix;
+  };
+}
