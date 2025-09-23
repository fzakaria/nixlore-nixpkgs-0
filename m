From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazytrivy: init at 1.2.0
Date: Tue, 23 Sep 2025 07:26:01 +0000
Message-ID: <445434.patch.928f46972e65@nixpkgs.nixlore.dev>
In-Reply-To: <445434@nixpkgs.nixlore.dev>
References: <445434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445434/commits/928f46972e6539fd7eb3e780e9fb07fe9717e46e
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazytrivy/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/la/lazytrivy/package.nix

diff --git a/pkgs/by-name/la/lazytrivy/package.nix b/pkgs/by-name/la/lazytrivy/package.nix
new file mode 100644
index 000000000000..47e94b231f7f
--- /dev/null
+++ b/pkgs/by-name/la/lazytrivy/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  trivy,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "lazytrivy";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "owenrumney";
+    repo = "lazytrivy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fhHy54pIbYdj+mWCIx7Wla6x+J/w2f8+J+WSbt+WNwA=";
+  };
+
+  vendorHash = "sha256-dIe6zjWc8DVU9YQbYfmNUcfSh6MsdZZ8/A/EYLmPNkE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    wrapProgram $out/bin/lazytrivy \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          trivy
+        ]
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI to do vulnerability scanning using trivy";
+    homepage = "https://github.com/owenrumney/lazytrivy";
+    changelog = "https://github.com/owenrumney/lazytrivy/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "lazytrivy";
+  };
+})
