From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] testers.hasPkgConfigModules: make output a bash comment
Date: Sat, 22 Aug 2026 20:32:26 +0000
Message-ID: <555503.patch.352121970f75@nixpkgs.nixlore.dev>
In-Reply-To: <555503@nixpkgs.nixlore.dev>
References: <555503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555503/commits/352121970f75e82b1b61b92f9b4a3867ca5a93ae
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/hasPkgConfigModules/tester.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
index b0b76f1e70d0..32062bf47884 100644
--- a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
+++ b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
@@ -56,7 +56,7 @@ runCommand testName
           } pkg-config module $moduleName exists at version $moduleVersion != $version (drv version)"
           ((versionMismatch+=1))
         fi
-        printf '%s\t%s\n' "$moduleName" "$version" >> "$out"
+        printf '# %s\t%s\n' "$moduleName" "$version" >> "$out"
       else
         echo "❌ pkg-config module $moduleName was not found"
         ((notFound+=1))
