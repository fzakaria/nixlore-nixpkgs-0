From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kernel: add selftestsForKernel
Date: Fri, 20 Nov 2026 14:17:10 +0000
Message-ID: <590876.patch.d900be143755@nixpkgs.nixlore.dev>
In-Reply-To: <590876@nixpkgs.nixlore.dev>
References: <590876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590876/commits/d900be143755541024a9b0606de7c4aa5ce4658c
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index cb5befcab839..4b53aebb004b 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -384,6 +384,7 @@ lib.makeOverridable (
             {
               inherit versionDoesNotDependOnPatchesEtc;
               testsForKernel = nixosTests.kernel-generic.passthru.testsForKernel overridableKernel;
+              selftestsForKernel = nixosTests.kernel-generic.passthru.selftestsForKernel overridableKernel;
               # Disabled by default, because the infinite recursion is hard to understand. The other test's error is better and produces a shorter trace.
               # inherit versionDoesNotDependOnPatchesEtcNixOS;
             }
