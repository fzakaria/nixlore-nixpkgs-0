From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchMavenArtifact: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 20:27:28 +0000
Message-ID: <552757.patch.a33ca2814c37@nixpkgs.nixlore.dev>
In-Reply-To: <552757@nixpkgs.nixlore.dev>
References: <552757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552757/commits/a33ca2814c37a61c6a2f3a1127f0502109d1542e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchmavenartifact/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/fetchmavenartifact/default.nix b/pkgs/build-support/fetchmavenartifact/default.nix
index 67fcdc48c9c5..58b923d2e1fc 100644
--- a/pkgs/build-support/fetchmavenartifact/default.nix
+++ b/pkgs/build-support/fetchmavenartifact/default.nix
@@ -84,6 +84,10 @@ in
 stdenv.mkDerivation {
   inherit pname version meta;
   dontUnpack = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   # By moving the jar to $out/share/java we make it discoverable by java
   # packages packages that mention this derivation in their buildInputs.
   installPhase = ''
