From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyannote-metric: relax hatchling constraint
Date: Wed, 25 Nov 2026 17:55:17 +0000
Message-ID: <593193.patch.8618fc2cacc8@nixpkgs.nixlore.dev>
In-Reply-To: <593193@nixpkgs.nixlore.dev>
References: <593193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593193/commits/8618fc2cacc8f6bd85ff698f34267e8604eabb9e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyannote-metrics/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyannote-metrics/default.nix b/pkgs/development/python-modules/pyannote-metrics/default.nix
index ec1cd3acdee5..dd9e9cc98e71 100644
--- a/pkgs/development/python-modules/pyannote-metrics/default.nix
+++ b/pkgs/development/python-modules/pyannote-metrics/default.nix
@@ -37,6 +37,8 @@ buildPythonPackage (finalAttrs: {
   };
 
   postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling==1.32.0" hatchling
     substituteInPlace src/pyannote/metrics/cli.py \
       --replace-fail 'version="Evaluation"' 'version="${finalAttrs.version}"'
   '';
