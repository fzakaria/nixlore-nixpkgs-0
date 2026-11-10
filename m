From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] louvre: fix build
Date: Tue, 10 Nov 2026 08:15:28 +0000
Message-ID: <585989.patch.769c183302a5@nixpkgs.nixlore.dev>
In-Reply-To: <585989@nixpkgs.nixlore.dev>
References: <585989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585989/commits/769c183302a5d36aa0bedc57711ed69e82747755
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/louvre/missing-includes.patch | 48 +++++++++++++++++++
 pkgs/by-name/lo/louvre/package.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/lo/louvre/missing-includes.patch

diff --git a/pkgs/by-name/lo/louvre/missing-includes.patch b/pkgs/by-name/lo/louvre/missing-includes.patch
new file mode 100644
index 000000000000..bd165a64f1bf
--- /dev/null
+++ b/pkgs/by-name/lo/louvre/missing-includes.patch
@@ -0,0 +1,48 @@
+diff --git a/lib/core/private/LCompositorPrivate.h b/lib/core/private/LCompositorPrivate.h
+index 4de2495..5acec8e 100644
+--- a/lib/core/private/LCompositorPrivate.h
++++ b/lib/core/private/LCompositorPrivate.h
+@@ -14,6 +14,7 @@
+ #include <unistd.h>
+ #include <string>
+ #include <filesystem>
++#include <mutex>
+ #include <set>
+ #include <unordered_set>
+ 
+diff --git a/lib/protocols/GammaControl/RGammaControl.cpp b/lib/protocols/GammaControl/RGammaControl.cpp
+index 1f503ed..e1e1431 100644
+--- a/lib/protocols/GammaControl/RGammaControl.cpp
++++ b/lib/protocols/GammaControl/RGammaControl.cpp
+@@ -5,6 +5,7 @@
+ #include <LCompositor.h>
+ #include <LUtils.h>
+ #include <fcntl.h>
++#include <unistd.h>
+ 
+ using namespace Louvre::Protocols::GammaControl;
+ 
+diff --git a/lib/protocols/LinuxDMABuf/LDMABuffer.cpp b/lib/protocols/LinuxDMABuf/LDMABuffer.cpp
+index 059cd36..60317ea 100644
+--- a/lib/protocols/LinuxDMABuf/LDMABuffer.cpp
++++ b/lib/protocols/LinuxDMABuf/LDMABuffer.cpp
+@@ -2,6 +2,7 @@
+ #include <protocols/LinuxDMABuf/LDMABuffer.h>
+ #include <LCompositor.h>
+ #include <LSurface.h>
++#include <unistd.h>
+ 
+ using namespace Louvre::Protocols::Wayland;
+ using namespace Louvre;
+diff --git a/lib/protocols/Wayland/RDataOffer.cpp b/lib/protocols/Wayland/RDataOffer.cpp
+index 62a72d3..3481dc6 100644
+--- a/lib/protocols/Wayland/RDataOffer.cpp
++++ b/lib/protocols/Wayland/RDataOffer.cpp
+@@ -3,6 +3,7 @@
+ #include <protocols/Wayland/GSeat.h>
+ #include <LClient.h>
+ #include <LDNDSession.h>
++#include <unistd.h>
+ 
+ using namespace Louvre;
+ using namespace Louvre::Protocols::Wayland;
diff --git a/pkgs/by-name/lo/louvre/package.nix b/pkgs/by-name/lo/louvre/package.nix
index 14a78f15b6a9..30a6188d0df6 100644
--- a/pkgs/by-name/lo/louvre/package.nix
+++ b/pkgs/by-name/lo/louvre/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/src";
 
+  patches = [ ./missing-includes.patch ];
+
   postPatch = ''
     substituteInPlace examples/meson.build \
       --replace-fail "/usr/local/share/wayland-sessions" "${placeholder "out"}/share/wayland-sessions"
