From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] gradescope-submit: drop
Date: Sun, 15 Feb 2026 21:22:39 +0000
Message-ID: <490832.patch.98ab1511837f@nixpkgs.nixlore.dev>
In-Reply-To: <490832@nixpkgs.nixlore.dev>
References: <490832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490832/commits/98ab1511837f572f94cd3f5095fab5be7659f138
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradescope-submit/package.nix | 36 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/gr/gradescope-submit/package.nix

diff --git a/pkgs/by-name/gr/gradescope-submit/package.nix b/pkgs/by-name/gr/gradescope-submit/package.nix
deleted file mode 100644
index 598bf6f2bcee..000000000000
--- a/pkgs/by-name/gr/gradescope-submit/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  ocamlPackages,
-}:
-
-ocamlPackages.buildDunePackage rec {
-  pname = "gradescope_submit";
-  version = "2.0.2";
-
-  src = fetchFromGitHub {
-    owner = "nmittu";
-    repo = "gradescope-submit";
-    rev = version;
-    hash = "sha256-BVNXipgw0wz3PRGYvur8jrXZw/6i0fZ+MOZHzXzlFOk=";
-  };
-
-  buildInputs = with ocamlPackages; [
-    core
-    core_unix
-    cohttp
-    cohttp-lwt-unix
-    lambdasoup
-    toml
-    yojson
-    lwt_ssl
-  ];
-
-  meta = {
-    description = "Small script to submit to Gradescope via GitHub";
-    homepage = "https://github.com/nmittu/gradescope-submit";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "submit";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2dc704cd0e28..d050c611e58f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -937,6 +937,7 @@ mapAliases {
   graalvm-ce = throw "'graalvm-ce' has been renamed to/replaced by 'graalvmPackages.graalvm-ce'"; # Converted to throw 2025-10-27
   graalvm-oracle = throw "'graalvm-oracle' has been renamed to/replaced by 'graalvmPackages.graalvm-oracle'"; # Converted to throw 2025-10-27
   graalvmCEPackages = throw "'graalvmCEPackages' has been renamed to/replaced by 'graalvmPackages'"; # Converted to throw 2025-10-27
+  gradescope-submit = throw "'gradescrope-submit' has been removed as it has been unmaintained upstream since August 2023"; # Added 2026-02-15
   gradience = throw "`gradience` has been removed because it was archived upstream."; # Added 2025-09-20
   gradleGen = throw "'gradleGen' has been moved to `gradle-packages.mkGradle`."; # Added 2025-11-02
   grafana_reporter = throw "'grafana_reporter' has been renamed to/replaced by 'grafana-reporter'"; # Converted to throw 2025-10-27
