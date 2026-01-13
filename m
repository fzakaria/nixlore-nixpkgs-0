From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] luarocks-packages-updater: always log run_luarocks
Date: Tue, 13 Jan 2026 13:44:58 +0000
Message-ID: <479690.patch.a12b4822ba48@nixpkgs.nixlore.dev>
In-Reply-To: <479690@nixpkgs.nixlore.dev>
References: <479690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479690/commits/a12b4822ba48a54913a440606afc9a90df581345
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the current implementation it doesn't change a thing as run_luarocks
is only called once, but this is more logical IMO.
---
 pkgs/by-name/lu/luarocks-packages-updater/updater.py | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
index fb934eefee5e..8b70d01d41b0 100755
--- a/pkgs/by-name/lu/luarocks-packages-updater/updater.py
+++ b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
@@ -373,6 +373,7 @@ def track_version_change(
 
 @retry(subprocess.CalledProcessError, tries=3, delay=3, backoff=2)
 def run_luarocks(cmd: list[str]) -> str:
+    log.debug("running %s", " ".join(cmd))
     return subprocess.check_output(cmd, text=True)
 
 
@@ -412,8 +413,6 @@ def generate_pkg_nix(plug: LuaPlugin):
             if lua_dir := os.getenv(f"LUA_{luaver}"):
                 cmd.append(f"--lua-dir={lua_dir}")
 
-        log.debug("running %s", " ".join(cmd))
-
         output = run_luarocks(cmd)
         ## FIXME: luarocks nix command output isn't formatted properly
         output = "callPackage(\n" + output.strip() + ") {};\n\n"
