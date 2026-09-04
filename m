From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] cargo-auditable-cargo-wrapper: enable strictDeps, enable structuredAttrs
Date: Fri, 04 Sep 2026 13:58:15 +0000
Message-ID: <559899.patch.6749ed78c91b@nixpkgs.nixlore.dev>
In-Reply-To: <559899@nixpkgs.nixlore.dev>
References: <559899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559899/commits/6749ed78c91b9a863dcf11ebd19a233a12316cd1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/rust/cargo-auditable-cargo-wrapper.nix          | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/rust/cargo-auditable-cargo-wrapper.nix b/pkgs/development/compilers/rust/cargo-auditable-cargo-wrapper.nix
index 420b3bc82052..4878387dcb57 100644
--- a/pkgs/development/compilers/rust/cargo-auditable-cargo-wrapper.nix
+++ b/pkgs/development/compilers/rust/cargo-auditable-cargo-wrapper.nix
@@ -14,6 +14,8 @@ else
     {
       nativeBuildInputs = [ makeBinaryWrapper ];
 
+      strictDeps = true;
+
       passthru.tests =
         runCommand "rust-audit-info-test"
           {
@@ -23,6 +25,8 @@ else
             rust-audit-info ${lib.getBin rust-audit-info}/bin/rust-audit-info > $out
           '';
 
+      __structuredAttrs = true;
+
       meta = cargo-auditable.meta // {
         mainProgram = "cargo";
       };
