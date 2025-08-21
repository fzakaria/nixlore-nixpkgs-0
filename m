From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npingler: init at unstable-2025-08-21
Date: Thu, 21 Aug 2025 23:54:25 +0000
Message-ID: <435716.patch.c47d779ed356@nixpkgs.nixlore.dev>
In-Reply-To: <435716@nixpkgs.nixlore.dev>
References: <435716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435716/commits/c47d779ed356b392c849eb79be02d6c40ae4807c
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npingler/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/np/npingler/package.nix

diff --git a/pkgs/by-name/np/npingler/package.nix b/pkgs/by-name/np/npingler/package.nix
new file mode 100644
index 000000000000..6223a0eaac79
--- /dev/null
+++ b/pkgs/by-name/np/npingler/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "npingler";
+  version = "unstable-2025-08-21";
+
+  src = fetchFromGitHub {
+    owner = "9999years";
+    repo = "npingler";
+    rev = "de47bb5c5c188ba3b36958c2284dbc6d24f2687f";
+    hash = "sha256-4Q8oG2iem9dgsTTEFfhyw2rPAxtXdGx+Uhb/9uAdUy4=";
+  };
+
+  cargoHash = "sha256-wTW0cwi6C2WRlH2ifPMTdLAEZg4VbE5Jr5Mh+e+SjaM=";
+
+  meta = {
+    description = "Nix profile manager for use with npins";
+    homepage = "https://github.com/9999years/npingler";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers._9999years
+    ];
+    mainProgram = "npingler";
+  };
+
+  passthru.updateScript = nix-update-script { };
+}
