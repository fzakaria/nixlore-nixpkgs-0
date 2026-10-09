From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zentra: use checkFlags instead of checkFlagsArray
Date: Fri, 09 Oct 2026 12:13:04 +0000
Message-ID: <572105.patch.0c1f0f2e912f@nixpkgs.nixlore.dev>
In-Reply-To: <572105@nixpkgs.nixlore.dev>
References: <572105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572105/commits/0c1f0f2e912f476ed2cb14e88b8409542ec46a7c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zentra/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zentra/package.nix b/pkgs/by-name/ze/zentra/package.nix
index 7ac68065a633..5ee2e1e1f7ce 100644
--- a/pkgs/by-name/ze/zentra/package.nix
+++ b/pkgs/by-name/ze/zentra/package.nix
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wrapProgram $out/bin/zentra --prefix PATH : ${lib.makeBinPath [ gitMinimal ]}
   '';
 
-  checkFlagsArray = [
+  checkFlags = [
     # Some details are missing for these tests
     "--skip=incremental::detect::tests::compute_change_set_git_includes_committed_and_dirty"
     "--skip=incremental::detect::tests::working_tree_changes_includes_non_ascii_filename"
