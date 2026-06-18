From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jenv: init at 0.6.0-unstable-2026-02-22
Date: Thu, 18 Jun 2026 17:07:45 +0000
Message-ID: <533034.patch.9c72a84aa77d@nixpkgs.nixlore.dev>
In-Reply-To: <533034@nixpkgs.nixlore.dev>
References: <533034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533034/commits/9c72a84aa77dacc643c2a363b0b97ec92ea369b5
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jenv/package.nix | 54 ++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/je/jenv/package.nix

diff --git a/pkgs/by-name/je/jenv/package.nix b/pkgs/by-name/je/jenv/package.nix
new file mode 100644
index 000000000000..717b81dbdfb0
--- /dev/null
+++ b/pkgs/by-name/je/jenv/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jenv";
+  version = "0.6.0-unstable-2026-02-22";
+
+  src = fetchFromGitHub {
+    owner = "jenv";
+    repo = "jenv";
+    rev = "a771525269be4637e5b29d6adbba28be93953c02";
+    hash = "sha256-Mpe9r6yK39I8tKDSA8EI78/NCYd6xM3+aCgDkTlQISk=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  dontBuild = true;
+
+  postPatch = ''
+    patchShebangs bin libexec
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d $out
+    cp -r bin libexec available-plugins fish $out/
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    installShellCompletion  \
+      --bash completions/jenv.bash  \
+      --fish completions/jenv.fish  \
+      --zsh completions/jenv.zsh
+  '';
+
+  meta = {
+    description = "Java environment manager";
+    homepage = "https://github.com/jenv/jenv";
+    mainProgram = "jenv";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
