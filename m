From: "lenny" <me@lenny.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] convoyeur: init at 0.1.1
Date: Wed, 11 Mar 2026 20:14:54 +0000
Message-ID: <499017.patch.fe9ae53f0dbf@nixpkgs.nixlore.dev>
In-Reply-To: <499017@nixpkgs.nixlore.dev>
References: <499017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499017/commits/fe9ae53f0dbfd49b9378028257277db51267fba7
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convoyeur/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/co/convoyeur/package.nix

diff --git a/pkgs/by-name/co/convoyeur/package.nix b/pkgs/by-name/co/convoyeur/package.nix
new file mode 100644
index 000000000000..f9406551c0f5
--- /dev/null
+++ b/pkgs/by-name/co/convoyeur/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromCodeberg,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "convoyeur";
+  version = "0.1.1";
+
+  src = fetchFromCodeberg {
+    owner = "classabbyamp";
+    repo = "convoyeur";
+    tag = "v${version}";
+    hash = "sha256-gfOmi3yyGEjGPooWocCBIO5wR5hKgz4HmbJBiIMh4RE=";
+  };
+
+  cargoHash = "sha256-rMRKTaKleO5QNeLM0jAOJ2kCKGfJxQWACWTqU8A8wt8=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "IRCv3 FILEHOST extension adapter to external file upload services";
+    homepage = "https://codeberg.org/classabbyamp/convoyeur";
+    mainProgram = "convoyeur";
+    license = lib.licenses.liliq-p-11;
+    maintainers = with lib.maintainers; [ lenny ];
+  };
+}
