From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] repgrep: 0.16.1 -> 0.17.0
Date: Sun, 30 Aug 2026 14:36:08 +0000
Message-ID: <558063.patch.65ad9bd45726@nixpkgs.nixlore.dev>
In-Reply-To: <558063@nixpkgs.nixlore.dev>
References: <558063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558063/commits/65ad9bd457269cfc4d74e2aaeb7f2ee47d6b3ef0
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/repgrep/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/repgrep/package.nix b/pkgs/by-name/re/repgrep/package.nix
index d908c57823e9..21aea857965d 100644
--- a/pkgs/by-name/re/repgrep/package.nix
+++ b/pkgs/by-name/re/repgrep/package.nix
@@ -11,16 +11,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "repgrep";
-  version = "0.16.1";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "acheronfail";
     repo = "repgrep";
     tag = finalAttrs.version;
-    hash = "sha256-hLRl8mKRaufneJNBQqPsH+48ZQGxFBNgulXcaK4/6s4=";
+    hash = "sha256-cAk2TUfdp9Qw1MVHYNmBFB5HtrWNTfa5K8ylNZLYjqQ=";
   };
 
-  cargoHash = "sha256-ALp6BQNWpylHPBeLs/4hugN1ulCdctOmgu55Lmt8wjI=";
+  cargoHash = "sha256-nFK285is1AR9ffYNoQUYbZh7TMcsurt4Hb/OPtq0e5c=";
+
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Requires access to a controlling terminal, which is unavailable in the sandbox.
+    "--skip=reads_ui_events_from_tty_when_stdin_is_a_pipe"
+  ];
 
   nativeBuildInputs = [
     asciidoctor
@@ -37,7 +42,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     popd
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    # As it can be seen here: https://github.com/acheronfail/repgrep/blob/0.16.1/.github/workflows/release.yml#L206, the completions are just the same as ripgrep
+    # rgr reuses ripgrep's completions; see
+    # https://github.com/acheronfail/repgrep/blob/${finalAttrs.version}/.github/workflows/release.yml
     installShellCompletion --cmd rgr \
       --bash <(${lib.getExe ripgrep} --generate complete-bash | sed 's/-c rg/-c rgr/') \
       --zsh <(${lib.getExe ripgrep} --generate complete-zsh | sed 's/-c rg/-c rgr/') \
