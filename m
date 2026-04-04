From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: provide keras dependency
Date: Sat, 04 Apr 2026 12:58:25 +0000
Message-ID: <506609.patch.dab66585b721@nixpkgs.nixlore.dev>
In-Reply-To: <506609@nixpkgs.nixlore.dev>
References: <506609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506609/commits/dab66585b7211a401ed46618da3cbd38562c12f9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frigate imports tensorflow.keras which is an indirection for keras, but
our tensorflow version does not depend on keras.

Closes: #506591
---
 pkgs/by-name/fr/frigate/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 8db02d035474..8cb605a69061 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -165,6 +165,7 @@ python3Packages.buildPythonApplication rec {
     importlib-metadata
     importlib-resources
     joserfc
+    keras # via tensorflow.keras
     librosa
     markupsafe
     memray
