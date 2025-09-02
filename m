From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] multipass: patch working dir base from `/usr/local` to `/var/lib`
Date: Tue, 02 Sep 2025 08:18:53 +0000
Message-ID: <439454.patch.50b7c16e5f2c@nixpkgs.nixlore.dev>
In-Reply-To: <439454@nixpkgs.nixlore.dev>
References: <439454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439454/commits/50b7c16e5f2cd08363507b9411d7acdfd94a72a7
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multipass/base_dir_linux.patch | 13 +++++++++++++
 pkgs/by-name/mu/multipass/multipassd.nix       |  5 +++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/mu/multipass/base_dir_linux.patch

diff --git a/pkgs/by-name/mu/multipass/base_dir_linux.patch b/pkgs/by-name/mu/multipass/base_dir_linux.patch
new file mode 100644
index 000000000000..c1f71886081a
--- /dev/null
+++ b/pkgs/by-name/mu/multipass/base_dir_linux.patch
@@ -0,0 +1,13 @@
+diff --git i/src/platform/platform_linux.cpp w/src/platform/platform_linux.cpp
+index 987eaeffd..226623f29 100644
+--- i/src/platform/platform_linux.cpp
++++ w/src/platform/platform_linux.cpp
+@@ -468,7 +468,7 @@ std::filesystem::path mp::platform::Platform::get_root_cert_dir() const
+     using Path = std::filesystem::path;
+     const auto base_dir = utils::in_multipass_snap()
+                               ? Path{utils::snap_common_dir().toStdString()} / "data"
+-                              : Path{"/usr/local/etc"};
++                              : Path{"/var/lib/multipass/config"};
+ 
+     return base_dir / daemon_name;
+ }
diff --git a/pkgs/by-name/mu/multipass/multipassd.nix b/pkgs/by-name/mu/multipass/multipassd.nix
index 332c4ec66e7f..284a72580cc4 100644
--- a/pkgs/by-name/mu/multipass/multipassd.nix
+++ b/pkgs/by-name/mu/multipass/multipassd.nix
@@ -52,6 +52,11 @@ stdenv.mkDerivation {
     # unreachable path was not annotated as such - this patch adds the annotation to ensure
     # that the test suite passes in the nix build process.
     ./test_unreachable_call.patch
+    # By default, the base dir for placing generated config and certs is in /usr/local
+    # which can cause some issues if the permissions are set incorrectly - which appears
+    # to be the case when Multipass creates the dir. The Nix module already uses /var/lib/multipass
+    # so this patch switches the base dir there, where permissions should already be set
+    ./base_dir_linux.patch
   ];
 
   postPatch = ''
