From: "Erdem Guner" <gunererd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] helix-health: init at 1.0.2
Date: Sat, 18 Oct 2025 14:51:32 +0000
Message-ID: <453245.patch.be22e1306074@nixpkgs.nixlore.dev>
In-Reply-To: <453245@nixpkgs.nixlore.dev>
References: <453245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453245/commits/be22e1306074f30264e674c4067072a9ddba426a
X-GitHub-Login: gunererd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helix-health/package.nix | 47 ++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/he/helix-health/package.nix

diff --git a/pkgs/by-name/he/helix-health/package.nix b/pkgs/by-name/he/helix-health/package.nix
new file mode 100644
index 000000000000..557850a7cf84
--- /dev/null
+++ b/pkgs/by-name/he/helix-health/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGo125Module,
+  fetchFromGitHub,
+  makeWrapper,
+  helix,
+}:
+
+buildGo125Module (finalAttrs: {
+  pname = "helix-health";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "gunererd";
+    repo = "helix-health";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-zfdensdAOo4VtJWl3k5o/zfeu/9DddW85aq6VI1ZZRw=";
+  };
+
+  vendorHash = "sha256-BStOOu6GxqKToSA9cEyIzJdgK2T7PPhfReuacFnh2fU=";
+
+  # Temporarily patch go.mod to work with available Go version
+  postPatch = ''
+    substituteInPlace go.mod \
+      --replace "go 1.25.2" "go 1.25.1"
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/helix-health \
+      --prefix PATH : ${lib.makeBinPath [ helix ]}
+  '';
+
+  meta = {
+    description = "Interactive TUI for viewing and searching Helix editor's health information";
+    homepage = "https://github.com/gunererd/helix-health";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gunererd ];
+    mainProgram = "helix-health";
+  };
+})
