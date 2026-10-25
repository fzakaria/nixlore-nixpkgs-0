From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unified-memory-framework: fix races between file provider tests
Date: Sun, 25 Oct 2026 17:20:47 +0000
Message-ID: <578908.patch.04bcf623a00a@nixpkgs.nixlore.dev>
In-Reply-To: <578908@nixpkgs.nixlore.dev>
References: <578908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578908/commits/04bcf623a00a231631b125e6ff31d7285edff47b
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several tests create their file memory provider's backing file under
the same name in the same working directory, and race when ctest runs
them in parallel, which makes the check phase fail intermittently.
Apply the upstream fix that gives each test its own file name.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/un/unified-memory-framework/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/un/unified-memory-framework/package.nix b/pkgs/by-name/un/unified-memory-framework/package.nix
index 3acaa9a1508b..c34898aa433c 100644
--- a/pkgs/by-name/un/unified-memory-framework/package.nix
+++ b/pkgs/by-name/un/unified-memory-framework/package.nix
@@ -76,6 +76,14 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/oneapi-src/unified-memory-framework/commit/3ab0bc195f72060555f154475ec3abe01d2ba742.patch";
       hash = "sha256-0+dgOFNmGrxXPWxtsc1mvzj0V8+eJhH2HkGooDcNdhs=";
     })
+    # Several file provider tests share a backing file name in the same
+    # working directory and race when ctest runs them in parallel.
+    # https://github.com/oneapi-src/unified-memory-framework/pull/1620
+    (fetchpatch {
+      name = "use-different-temporary-file-names.patch";
+      url = "https://github.com/oneapi-src/unified-memory-framework/commit/afa229239daabfee2722f780f83d933654d5965a.patch";
+      hash = "sha256-mDQCz9sAxFemsGGhY6hwx4vsQgSrchuik/a4+7Gdp9M=";
+    })
   ];
 
   postPatch = ''
