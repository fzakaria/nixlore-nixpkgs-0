From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spacy: remove typer-slim from the required deps
Date: Wed, 18 Feb 2026 17:55:51 +0000
Message-ID: <491824.patch.bb99875a86a6@nixpkgs.nixlore.dev>
In-Reply-To: <491824@nixpkgs.nixlore.dev>
References: <491824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491824/commits/bb99875a86a60854b4c3ce6be7b793b10301caa8
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`typer-slim` was replaced by `typer` in #491060 but spaCy the check
wants a wheel named `typer-slim`, which we don't provide. We can remove
this once upstream removes the dependency on `typer-slim`.

Fixes #491816
---
 pkgs/development/python-modules/spacy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index 3f13dfc9c48f..0b7f102771c2 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -68,6 +68,10 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "thinc" ];
 
+  # We provide typer, not typer-slim, so the dependency check fails.
+  # Remove if/when https://github.com/explosion/spaCy/pull/13922 merges.
+  pythonRemoveDeps = [ "typer-slim" ];
+
   dependencies = [
     catalogue
     cymem
