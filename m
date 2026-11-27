From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] koboldcpp: open the browser on Wayland
Date: Fri, 27 Nov 2026 21:00:46 +0000
Message-ID: <594339.patch.3735025c5036@nixpkgs.nixlore.dev>
In-Reply-To: <594339@nixpkgs.nixlore.dev>
References: <594339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594339/commits/3735025c50367198cade4978d00720613347a3c6
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koboldcpp/nixos-runtime-paths.patch | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ko/koboldcpp/nixos-runtime-paths.patch b/pkgs/by-name/ko/koboldcpp/nixos-runtime-paths.patch
index 5314c0296ef7..dab63977f70b 100644
--- a/pkgs/by-name/ko/koboldcpp/nixos-runtime-paths.patch
+++ b/pkgs/by-name/ko/koboldcpp/nixos-runtime-paths.patch
@@ -1,7 +1,8 @@
 --- a/koboldcpp.py
 +++ b/koboldcpp.py
 @@ -5080,8 +5080,7 @@
-         if os.name == "posix" and "DISPLAY" in os.environ:  # UNIX-like systems
+-        if os.name == "posix" and "DISPLAY" in os.environ:  # UNIX-like systems
++        if sys.platform == "linux" and (os.environ.get("DISPLAY") or os.environ.get("WAYLAND_DISPLAY")):
              clean_env = os.environ.copy()
              clean_env.pop("LD_LIBRARY_PATH", None)
 -            clean_env["PATH"] = "/usr/bin:/bin"
