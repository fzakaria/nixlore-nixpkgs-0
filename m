From: "Caco4Cake" <4749670+Caco4Cake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: add missing XSMP runtime libraries
Date: Sun, 29 Nov 2026 07:45:35 +0000
Message-ID: <594933.patch.cab81b64d5e9@nixpkgs.nixlore.dev>
In-Reply-To: <594933@nixpkgs.nixlore.dev>
References: <594933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594933/commits/cab81b64d5e9ef5e011a22110060ea120298019d
X-GitHub-Login: Caco4Cake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When KDE session termination is triggered without the XSMP runtime libs,
and you have more than one window open, KDE closes each window individually.
This causes only the last of them to restore,
when the Firefox session restoration option is enabled.

Firefox loads libSM and libICE dynamically for XSMP support.
Both libraries are present in the dependency closure,
but they are missing from the wrapper's runtime library search path.
This prevents Firefox from registering with the session manager.

Add libSM and libICE to the Linux runtime library list to enable XSMP support.

Manually adding the libraries to LD_LIBRARY_PATH resolved the session restoration issue.
Confirmed on KDE Plasma (Wayland).

The patched Firefox 161.0 package builds successfully.
The libraries are automatically loaded and session manager registration was confirmed
with MozSM debug logging.

Assisted-by: ChatGPT (GPT-6.2)
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index a8c04f9f89e1..d86235547ff6 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -18,6 +18,8 @@
   libxxf86dga,
   libxt,
   libxscrnsaver,
+  libsm,
+  libice,
   libxext,
   libx11,
   alsa-lib,
@@ -112,6 +114,8 @@ let
             libnotify
             libdbusmenu-gtk3
             libxscrnsaver
+            libsm
+            libice
             cups
             pciutils
             vulkan-loader
