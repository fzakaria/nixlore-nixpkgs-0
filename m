From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/44] opencode: prefer caller ripgrep
Date: Sat, 07 Nov 2026 05:37:06 +0000
Message-ID: <584289.patch.6a4c30c00c56@nixpkgs.nixlore.dev>
In-Reply-To: <584289@nixpkgs.nixlore.dev>
References: <584289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584289/commits/6a4c30c00c560f335157a499d62037beb67855a5
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honor upstream PATH-based ripgrep discovery while retaining the packaged fallback and Darwin sysctl dependency.

Assisted-by: Codex (GPT-6)
(cherry picked from commit a484efa6fe7375efc8a7efaa40af231cc14d1f34)
---
 pkgs/by-name/op/opencode/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 1e4736fbed9f..1ce10147b566 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -156,16 +156,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -Dm755 dist/opencode-*/bin/opencode $out/bin/opencode
     wrapProgram $out/bin/opencode \
-     --prefix PATH : ${
-       lib.makeBinPath (
-         [
-           ripgrep
-         ]
-         ++ lib.optionals stdenv.hostPlatform.isDarwin [
-           sysctl
-         ]
-       )
-     } \
+     --suffix PATH : ${lib.makeBinPath [ ripgrep ]} \
+     ${lib.optionalString stdenv.hostPlatform.isDarwin "--prefix PATH : ${lib.makeBinPath [ sysctl ]}"} \
     --set OPENCODE_DISABLE_AUTOUPDATE true \
     --run '
       # NOTE: Once this workaround is removed we should switch back to using
