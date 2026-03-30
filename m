From: "Mikalai Seva" <mikalai.seva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell-custom-completion-claude: init at 0-unstable-2026-03-12
Date: Mon, 30 Mar 2026 11:23:54 +0000
Message-ID: <504963.patch.2fcf96ce201e@nixpkgs.nixlore.dev>
In-Reply-To: <504963@nixpkgs.nixlore.dev>
References: <504963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504963/commits/2fcf96ce201e537b3ac9542ccb2707bf80e45ae2
X-GitHub-Login: asakura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/nu/nushell-custom-completion-claude/package.nix

diff --git a/pkgs/by-name/nu/nushell-custom-completion-claude/package.nix b/pkgs/by-name/nu/nushell-custom-completion-claude/package.nix
new file mode 100644
index 000000000000..d915abb2167c
--- /dev/null
+++ b/pkgs/by-name/nu/nushell-custom-completion-claude/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  nushell,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nushell-custom-completion-claude";
+  version = "0-unstable-2026-03-12";
+
+  src = fetchurl {
+    url = "https://raw.githubusercontent.com/nushell/nu_scripts/196d94338d382561e7bacb29948ffcfa5ff1b2a1/custom-completions/claude/claude-completions.nu";
+    hash = "sha256-SzdCyuvCpDfuBfXbXylEYYwXf/Zg+zoK5M+73IbACiM=";
+  };
+
+  # It's a nushell script, so it doesn't need to be built
+  dontBuild = true;
+  dontUnpack = true;
+
+  runtimeDeps = [ nushell ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    ${lib.getExe nushell} --no-config-file $src
+  '';
+
+  installPhase = ''
+    install -Dm644 $src $out/share/nushell/custom-completions/claude.nu
+  '';
+
+  meta = with lib; {
+    description = "Claude completion for Nushell";
+    homepage = "https://github.com/nushell/nu_scripts/tree/main/custom-completions/claude";
+    license = licenses.mit;
+    maintainers = with maintainers; [ asakura ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e395e3bf8dff..d13bd1794168 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8750,6 +8750,10 @@ with pkgs;
         { };
   };
 
+  nushellCustomCompletions = recurseIntoAttrs {
+    claude = callPackage ../by-name/nu/nushell-custom-completion-claude/package.nix { };
+  };
+
   net-tools =
     # some platforms refer back to this from unixtools, so this is needed to
     # break the cycle
