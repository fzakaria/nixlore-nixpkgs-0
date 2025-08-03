From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_atf:_don=E2=80=99t_install_test_programs?=
Date: Sun, 03 Aug 2025 21:54:31 +0000
Message-ID: <430775.patch.f1b2ab45b4af@nixpkgs.nixlore.dev>
In-Reply-To: <430775@nixpkgs.nixlore.dev>
References: <430775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430775/commits/f1b2ab45b4af4707bb6318157cf09357b9a0a292
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atf/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
index ced8145fa934..8f0aa01360ae 100644
--- a/pkgs/by-name/at/atf/package.nix
+++ b/pkgs/by-name/at/atf/package.nix
@@ -53,6 +53,13 @@ stdenv.mkDerivation (finalAttrs: {
     kyua
   ];
 
+  # Don’t install the test programs for ATF itself; they’re useless
+  # other than as part of the `installCheckPhase`, and they contain
+  # non‐reproducible references to the build directory.
+  postInstall = ''
+    rm -r $out/tests
+  '';
+
   installCheckPhase = ''
     runHook preInstallCheck
     HOME=$TMPDIR PATH=$out/bin:$PATH kyua test
