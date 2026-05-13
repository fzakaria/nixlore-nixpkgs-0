From: "Yuki Sireneva" <sylfn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pqos-wrapper: remove unmaintained package
Date: Wed, 13 May 2026 20:26:13 +0000
Message-ID: <519902.patch.977b1c7d4a73@nixpkgs.nixlore.dev>
In-Reply-To: <519902@nixpkgs.nixlore.dev>
References: <519902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519902/commits/977b1c7d4a7319fc4f815d0fe6cc77680ba3eb28
X-GitHub-Login: purplesyringa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pq/pqos-wrapper/package.nix | 34 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/pq/pqos-wrapper/package.nix

diff --git a/pkgs/by-name/pq/pqos-wrapper/package.nix b/pkgs/by-name/pq/pqos-wrapper/package.nix
deleted file mode 100644
index e0a175023de5..000000000000
--- a/pkgs/by-name/pq/pqos-wrapper/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  intel-cmt-cat,
-  fetchFromGitLab,
-  python3,
-}:
-python3.pkgs.buildPythonApplication {
-  pname = "pqos-wrapper";
-  version = "unstable-2022-01-31";
-  pyproject = true;
-
-  src = fetchFromGitLab {
-    group = "sosy-lab";
-    owner = "software";
-    repo = "pqos-wrapper";
-    rev = "ce816497a07dcb4b931652b98359e4601a292b15";
-    hash = "sha256-SaYr6lVucpJjVtGgxRbDGYbOoBwdfEDVKtvD+M1L0o4=";
-  };
-
-  build-system = with python3.pkgs; [ setuptools ];
-
-  makeWrapperArgs = [ "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ intel-cmt-cat ]}" ];
-
-  pythonImportsCheck = [ "pqos_wrapper" ];
-
-  meta = {
-    description = "Wrapper for Intel PQoS for the purpose of using it in BenchExec";
-    homepage = "https://gitlab.com/sosy-lab/software/pqos-wrapper";
-    maintainers = with lib.maintainers; [ lorenzleutgeb ];
-    license = lib.licenses.asl20;
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "pqos_wrapper";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c94f1eb11bd1..35394aa79b45 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1723,6 +1723,7 @@ mapAliases {
   pot = throw "'pot' has been removed as it requires libsoup 2.4 which is EOL"; # Added 2025-10-09
   powerdns = throw "'powerdns' has been renamed to/replaced by 'pdns'"; # Converted to throw 2025-10-27
   powwow = throw "'powwow' has been removed, since it's unmaintained since 2021 and doesn't build with glibc 2.42"; # Added 2025-09-28
+  pqos-wrapper = throw "'pqos-wrapper' has been removed, since it's unmaintained since 2022 and archived upstream"; # Added 2026-05-13
   prboom-plus = throw "'prboom-plus' has been removed since it is unmaintained upstream."; # Added 2025-09-14
   preload = throw "'preload' has been removed due to lack of usage and being broken since its introduction into nixpkgs"; # Added 2025-11-29
   premid = throw "'premid' has been removed, as it has been archived upstream since July 2024. Consider using the browser extension instead."; # Added 2026-04-04
