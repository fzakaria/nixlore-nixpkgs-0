From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lrcsnc: init at 0.1.0
Date: Thu, 11 Sep 2025 01:38:00 +0000
Message-ID: <441933.patch.8e8fd0cdd5d3@nixpkgs.nixlore.dev>
In-Reply-To: <441933@nixpkgs.nixlore.dev>
References: <441933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441933/commits/8e8fd0cdd5d3c831c953401cd112937999f684df
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lr/lrcsnc/package.nix | 40 ++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/lr/lrcsnc/package.nix

diff --git a/pkgs/by-name/lr/lrcsnc/package.nix b/pkgs/by-name/lr/lrcsnc/package.nix
new file mode 100644
index 000000000000..d2759ad8b7cb
--- /dev/null
+++ b/pkgs/by-name/lr/lrcsnc/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "lrcsnc";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Endg4meZer0";
+    repo = "lrcsnc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gKb0cTpCPlyvJFthV1csn8HaVcUvXq+KC+nTT5sGhww=";
+  };
+
+  vendorHash = "sha256-ww+SXy29woGlb120sj1oGb4MIQJzpBCKGpUKYsYxTMk=";
+
+  ldflags = [ "-X lrcsnc/internal/setup.version=${finalAttrs.version}" ];
+
+  # The tests require network access
+  doCheck = false;
+
+  postInstall = ''
+    install -Dm644 LICENSE $out/share/licenses/lrcsnc/LICENSE
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Player-agnostic synced lyrics fetcher and displayer";
+    homepage = "https://github.com/Endg4meZer0/lrcsnc";
+    mainProgram = "lrcsnc";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ lonerOrz ];
+  };
+})
