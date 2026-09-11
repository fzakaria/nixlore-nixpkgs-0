From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tlottie: init at 0-unstable-2026-09-11
Date: Fri, 11 Sep 2026 19:42:05 +0000
Message-ID: <562377.patch.38e153832e18@nixpkgs.nixlore.dev>
In-Reply-To: <562377@nixpkgs.nixlore.dev>
References: <562377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562377/commits/38e153832e182f89c3e6b815c3254b73d717178e
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlottie/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/tl/tlottie/package.nix

diff --git a/pkgs/by-name/tl/tlottie/package.nix b/pkgs/by-name/tl/tlottie/package.nix
new file mode 100644
index 000000000000..a74dfa9d0ddb
--- /dev/null
+++ b/pkgs/by-name/tl/tlottie/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tlottie";
+  version = "0-unstable-2026-09-11";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dkaraush";
+    repo = "tlottie";
+    rev = "31f1b542f88e7b4be9a01e749920d857535fc715";
+    hash = "sha256-JsRB0VfYTXgtgwape1i4TFeA7vFS3ckUu1Hr56KRe2w=";
+  };
+
+  cargoHash = "sha256-R/l5zMRB/2/a4Yf6toPBBvJ1SvebWsGeumwW9U6b7So=";
+
+  buildFeatures = [ "c-api" ];
+
+  checkFlags = [
+    # called `Result::unwrap()` on an `Err` value: LimitExceeded(ParseMemory)
+    "--skip=dos::renderer_rejects_generated_work_after_successful_parse"
+  ];
+
+  postInstall = ''
+    install -Dm644 include/tlottie.h -t "''${!outputInclude:?}/include"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rust library for drawing Lottie animations";
+    homepage = "https://github.com/dkaraush/tlottie";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nickcao ];
+  };
+})
