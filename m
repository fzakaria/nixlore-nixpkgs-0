From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265: patch includedir in pkg-config module
Date: Sun, 15 Feb 2026 17:12:26 +0000
Message-ID: <490753.patch.51647b075696@nixpkgs.nixlore.dev>
In-Reply-To: <490753@nixpkgs.nixlore.dev>
References: <490753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490753/commits/51647b075696c410b0f4f7f959590208c9111af6
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should make no difference at the moment because it's done in the
fixup phase by the global hook which I'm intending to remove.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/x2/x265/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index 08cd86aaac54..87d116ee84e1 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -93,6 +93,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace cmake/Version.cmake \
       --replace-fail "unknown" "${finalAttrs.version}" \
       --replace-fail "0.0" "${finalAttrs.version}"
+
+    substituteInPlace x265.pc.in \
+      --replace-fail 'includedir=''${prefix}' 'includedir=${placeholder "dev"}'
   ''
   # There is broken and complicated logic when setting X265_LATEST_TAG for
   # mingwW64 builds. This bypasses the logic by setting it at the end of the
