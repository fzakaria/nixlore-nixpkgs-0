From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] profilarr-parser: init at 2.3.1
Date: Tue, 03 Nov 2026 00:01:47 +0000
Message-ID: <582478.patch.b12d4b2b9b9d@nixpkgs.nixlore.dev>
In-Reply-To: <582478@nixpkgs.nixlore.dev>
References: <582478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582478/commits/b12d4b2b9b9dc4b48de02e8cca56f67e97cce4e7
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: oh-my-pi (Claude Opus 5.5, GPT-6.1)
---
 pkgs/by-name/pr/profilarr-parser/package.nix | 39 ++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/pr/profilarr-parser/package.nix

diff --git a/pkgs/by-name/pr/profilarr-parser/package.nix b/pkgs/by-name/pr/profilarr-parser/package.nix
new file mode 100644
index 000000000000..d07b8c19cb27
--- /dev/null
+++ b/pkgs/by-name/pr/profilarr-parser/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildDotnetModule,
+  dotnetCorePackages,
+  profilarr,
+}:
+buildDotnetModule (finalAttrs: {
+  pname = "profilarr-parser";
+  inherit (profilarr) version src;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  projectFile = "src/services/parser/Parser.csproj";
+  nugetDeps = [ ];
+  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;
+  executables = [ "Parser" ];
+
+  # Upstream redirects output and intermediates to dist/parser, outside the
+  # project directory expected by buildDotnetModule's restore/build phases.
+  postPatch = ''
+    rm -f src/services/parser/Directory.Build.props
+  '';
+
+  postFixup = ''
+    mv "$out/bin/Parser" "$out/bin/profilarr-parser"
+  '';
+
+  meta = {
+    description = "Release-title and custom-format parser for Profilarr";
+    homepage = "https://github.com/Dictionarry-Hub/profilarr";
+    changelog = "https://github.com/Dictionarry-Hub/profilarr/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ shgew ];
+    mainProgram = "profilarr-parser";
+    platforms = lib.platforms.linux;
+  };
+})
