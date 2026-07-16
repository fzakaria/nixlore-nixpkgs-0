From: "Daylin Morgan" <me@dayl.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimble: 0.20.1 -> 0.24.1
Date: Thu, 16 Jul 2026 19:43:31 +0000
Message-ID: <542689.patch.4fe22fdbf28e@nixpkgs.nixlore.dev>
In-Reply-To: <542689@nixpkgs.nixlore.dev>
References: <542689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542689/commits/4fe22fdbf28ed444dfa2879837550614566d1b2f
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimble/package.nix | 90 ++++++++++++++++--------------
 1 file changed, 48 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
index f0b71115ca19..ed64b60dbc50 100644
--- a/pkgs/by-name/ni/nimble/package.nix
+++ b/pkgs/by-name/ni/nimble/package.nix
@@ -1,48 +1,54 @@
 {
   lib,
-  buildNimPackage,
   fetchFromGitHub,
-  nim,
-  openssl,
+  buildNimPackage,
   makeWrapper,
-
   nix-update-script,
-}:
 
-buildNimPackage (
-  final: prev: {
-    pname = "nimble";
-    version = "0.20.1";
-
-    src = fetchFromGitHub {
-      owner = "nim-lang";
-      repo = "nimble";
-      rev = "v${final.version}";
-      hash = "sha256-DV/cheAoG0UviYEYqfaonhrAl4MgjDwFqbbKx7jUnKE=";
-      fetchSubmodules = true;
-    };
-
-    nativeBuildInputs = [ makeWrapper ];
-    buildInputs = [ openssl ];
-
-    nimFlags = [ "--define:git_revision_override=${final.src.rev}" ];
-
-    doCheck = false; # it works on their machine
-
-    postInstall = ''
-      wrapProgram $out/bin/nimble \
-        --suffix PATH : ${lib.makeBinPath [ nim ]}
-    '';
-
-    passthru.updateScript = nix-update-script { };
-
-    meta = {
-      description = "Package manager for the Nim programming language";
-      homepage = "https://github.com/nim-lang/nimble";
-      changelog = "https://github.com/nim-lang/nimble/releases/tag/v${final.version}";
-      license = lib.licenses.bsd3;
-      mainProgram = "nimble";
-      teams = [ lib.teams.nim ];
-    };
-  }
-)
+  openssl,
+  nim,
+  useSystemNim ? true,
+}:
+buildNimPackage (finalAttrs: {
+
+  pname = "nimble";
+  version = "0.24.1";
+
+  src = fetchFromGitHub {
+    owner = "nim-lang";
+    repo = "nimble";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-39d9EsS0opz6vQzSE91gBRQbaTPeebVQLf/QdJoaD8o=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ openssl ];
+
+  nimFlags = [ "--define:git_revision_override=${finalAttrs.src.tag}" ];
+
+  doCheck = false; # it works on their machine
+
+  postInstall =
+    let
+      wrapperFlags = lib.concatStringsSep " " (
+        [ "--suffix PATH : ${lib.makeBinPath [ nim ]}" ]
+        ++ lib.optionals useSystemNim [
+          "--add-flag \"--nim:${lib.getExe nim}\""
+          "--add-flag '--useSystemNim'"
+        ]
+      );
+    in
+    "wrapProgram $out/bin/nimble ${wrapperFlags}";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Package manager for the Nim programming language";
+    homepage = "https://github.com/nim-lang/nimble";
+    changelog = "https://github.com/nim-lang/nimble/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    mainProgram = "nimble";
+    teams = [ lib.teams.nim ];
+  };
+})
