From: "Antti Harju" <antti@harju.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] relcheck: init at 1.8.12
Date: Sun, 09 Nov 2025 13:15:42 +0000
Message-ID: <460047.patch.2f28d834e974@nixpkgs.nixlore.dev>
In-Reply-To: <460047@nixpkgs.nixlore.dev>
References: <460047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460047/commits/2f28d834e97441b2b9de17271a7f68ee6c90d935
X-GitHub-Login: anttiharju
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/relcheck/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/re/relcheck/package.nix

diff --git a/pkgs/by-name/re/relcheck/package.nix b/pkgs/by-name/re/relcheck/package.nix
new file mode 100644
index 000000000000..8560f3ba9b81
--- /dev/null
+++ b/pkgs/by-name/re/relcheck/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+  makeWrapper,
+}:
+
+buildGoModule rec {
+  pname = "relcheck";
+  version = "1.8.12";
+  revision = "08e4c78ce043e149a546dc286ee216fde27289bb";
+
+  src = fetchFromGitHub {
+    owner = "anttiharju";
+    repo = "relcheck";
+    rev = revision;
+    hash = "sha256-mEPUtkOihRehaMg+qKSlmtFEmcHEacLvPt2ne0GZjDg=";
+  };
+
+  vendorHash = null;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/relcheck" \
+      --prefix PATH : ${lib.makeBinPath [ git ]}
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.revision=${revision}"
+    "-X main.version=${version}"
+    "-X main.time=2025-11-09T12:47:32Z"
+  ];
+
+  meta = {
+    homepage = "https://anttiharju.dev/relcheck/";
+    description = "Performant relative link checker";
+    changelog = "https://github.com/anttiharju/relcheck/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anttiharju ];
+    mainProgram = "relcheck";
+  };
+}
