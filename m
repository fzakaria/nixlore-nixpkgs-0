From: "melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slskd: enable System.Threading.Mutex.UnsafeDefaultMutexScopeGlobal
Date: Mon, 16 Nov 2026 03:57:35 +0000
Message-ID: <588878.patch.d2e80abb7321@nixpkgs.nixlore.dev>
In-Reply-To: <588878@nixpkgs.nixlore.dev>
References: <588878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588878/commits/d2e80abb7321f61b2b2ea4d108a81715a8efe800
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: unstable already has breaking-change update which fixes this
---
 pkgs/by-name/sl/slskd/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sl/slskd/package.nix b/pkgs/by-name/sl/slskd/package.nix
index ddfc28a916c1..82b0eb8f121c 100644
--- a/pkgs/by-name/sl/slskd/package.nix
+++ b/pkgs/by-name/sl/slskd/package.nix
@@ -28,6 +28,12 @@ buildDotnetModule rec {
     hash = "sha256-B0LAd9Fn1E5heGPk5dd7DoHWreHRxe42Xew5PmLId7g=";
   };
 
+  postPatch = ''
+    substituteInPlace src/slskd/slskd.csproj \
+      --replace-fail '</Project>' \
+      '<ItemGroup><RuntimeHostConfigurationOption Include="System.Threading.Mutex.UnsafeDefaultMutexScopeGlobal" Value="true"/></ItemGroup></Project>'
+  '';
+
   nativeBuildInputs = [
     nodejs
     npmHooks.npmConfigHook
