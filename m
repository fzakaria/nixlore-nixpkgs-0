From: "Enjeck C." <patrathewhiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: add xfce4-dev-tools hook example
Date: Fri, 31 Jul 2026 17:44:53 +0000
Message-ID: <547847.patch.b0b4fa364a2d@nixpkgs.nixlore.dev>
In-Reply-To: <547847@nixpkgs.nixlore.dev>
References: <547847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547847/commits/b0b4fa364a2d1241d1f16438229b6ea78d5faa47
X-GitHub-Login: enjeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/xfce4-dev-tools.section.md | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/doc/hooks/xfce4-dev-tools.section.md b/doc/hooks/xfce4-dev-tools.section.md
index a18295f4db67..465317480351 100644
--- a/doc/hooks/xfce4-dev-tools.section.md
+++ b/doc/hooks/xfce4-dev-tools.section.md
@@ -1,5 +1,14 @@
 # `xfce4-dev-tools` {#xfce4-dev-tools}
 
-This setup hook attempts to run `xdt-autogen` in `xdtAutogenPhase`, which is part of `preConfigurePhases`.
+This setup hook adds an `xdtAutogenPhase` that runs `xdt-autogen` before configure.
 
-[]{#dontUseXdtAutogenPhase} This behavior can be disabled by setting `dontUseXdtAutogenPhase` to `true`.
+Use this hook for Xfce packages that need `xdt-autogen` before configure.
+Add `xfce4-dev-tools` to `nativeBuildInputs` to enable the phase.
+
+```nix
+{
+  nativeBuildInputs = [ xfce4-dev-tools ];
+}
+```
+
+[]{#dontUseXdtAutogenPhase} Disable this behavior by setting `dontUseXdtAutogenPhase` to `true`.
