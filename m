From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: prefer caller ripgrep
Date: Tue, 13 Oct 2026 16:11:44 +0000
Message-ID: <573642.patch.a484efa6fe73@nixpkgs.nixlore.dev>
In-Reply-To: <573642@nixpkgs.nixlore.dev>
References: <573642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573642/commits/a484efa6fe7375efc8a7efaa40af231cc14d1f34
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honor upstream PATH-based ripgrep discovery while retaining the packaged fallback and Darwin sysctl dependency.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/op/opencode/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 4c093283769c..e57e0d17614c 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -161,16 +161,8 @@ stdenv.mkDerivation (finalAttrs: {
 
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
